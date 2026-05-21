#### 1. Build the image:
```
docker build -t stm8-gdb:latest .
```
#### 2. Make sure the image is built:
```
docker images
```
#### 3. Create a network if that is'nt created:
```
docker network create debug-net
```
#### 4. Start the OpenOCD GDB Server:
https://github.com/amanitum/openocd-container

#### 5. Run the container:
```
docker run -it --rm \
  --privileged \
  --user root \
  -v /dev/bus/usb:/dev/bus/usb \
  -v $(pwd):/workspace \
  --network debug-net \
  --name stm8-gdb \
  stm8-gdb:latest \
  stm8-gdb program.elf
```
#### 6. Check the container's connection to the network
```
docker ps --filter network=debug-net
```
#### 7. Connect the target in stm8-gdb:

(gdb) `target extended-remote openocd:3333` 
