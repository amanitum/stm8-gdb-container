docker run -it --rm \
  --privileged \
  --user root \
  -v /dev/bus/usb:/dev/bus/usb \
  -v $(pwd):/workspace \
  --network debug-net \
  --name stm8-gdb \
  stm8-gdb:latest \
  stm8-gdb program.elf
