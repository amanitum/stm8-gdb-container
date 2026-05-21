# Dockerfile for building the latest stm8-gdb from the official repository
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# --- 1. Install all necessary dependencies ---
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    wget \
    texinfo \
    libgmp-dev \
    libmpfr-dev \
    libmpc-dev \
    libncurses-dev \
    libreadline-dev \
    libexpat1-dev \
    libpython3-dev \
    flex \
    bison \
    autoconf \
    automake \
    libtool \
    pkg-config \
    python3 \
    python3-pip \
    sdcc \
    libusb-1.0-0-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# --- 2. Clone and build the latest stm8-gdb from the GitLab repository ---
# This version builds without issues in modern environments
ENV STM8_GDB_SRC=/tmp/stm8-gdb-src
ENV STM8_PATH=/opt/stm8-tools

# Clone the repository with the latest stm8-gdb
RUN git clone --depth 1 https://gitlab.com/spseol/mit-no/stm8-binutils-gdb.git $STM8_GDB_SRC && \
    cd $STM8_GDB_SRC && \
    # Apply standard configuration for building
    ./configure --prefix=$STM8_PATH --target=stm8-none-elf32 --program-prefix=stm8- && \
    # Build using all available CPU cores
    make -j$(nproc) && \
    make install

# --- 3. Install stm8flash (flashing tool) ---
WORKDIR /tmp
RUN git clone https://github.com/vdudouyt/stm8flash.git && \
    cd stm8flash && \
    make && \
    cp stm8flash $STM8_PATH/bin/ && \
    cd .. && rm -rf stm8flash

# --- 4. Clean up temporary files and set PATH ---
RUN rm -rf $STM8_GDB_SRC
ENV PATH="$STM8_PATH/bin:${PATH}"

# --- 5. Check versions of installed tools ---
RUN stm8-gdb --version && \
    stm8flash -V && \
    sdcc --version

WORKDIR /workspace
CMD ["/bin/bash"]
