<p align="center"><a href="https://github.com/aris-radio"><img src="https://raw.githubusercontent.com/aris-radio/.github/main/brand/banner.svg" alt="ARIS Radio. One open language for every device." width="100%"></a></p>

# firmware-stm32f4xx

Firmware of the ARISR radio module for the STM32F411 board in [`hardware-stm32f4xx`](https://github.com/aris-radio/hardware-stm32f4xx).

The application, the radio driver and the pin map are in [`firmware-core`](https://github.com/aris-radio/firmware-core), the
protocol in [`lib-protoarisr-c`](https://github.com/aris-radio/lib-protoarisr-c). This repository holds what belongs to
the chip: CMSIS, the ST HAL, memory layout and limits.

## Build and flash

Compiled images are in [Releases](https://github.com/aris-radio/firmware-stm32f4xx/releases). To build it:

```bash
./BUILD.sh            # arm-none-eabi-gcc of this machine; "./BUILD.sh docker" needs only Docker
./FLASH.sh swd        # ST-Link. Also: uart, usb, cube
make clean all HSE=25 # for a board with a crystal of 25 MHz, such as many Black Pill
```

`lib/configure.sh` downloads the two libraries unless they are cloned next to this repository.

## First use

A new module does not transmit until it has a network:

```bash
pip install ./lib-arisr-c/python
export ARISR_PORT=/dev/ttyUSB0
arisr keygen                                  # once per network, keep it secret
arisr config --net-a ARIS --region EU868      # asks for the key
arisr info
arisr send "hello"
```

## Limits

| | |
|---|---|
| Longest message | 2048 bytes |
| Nodes remembered | 64 |
| Flash / RAM used | 34 KB / 49 KB of 512 / 128 KB |
| Configuration store | sectors 6 and 7 (last 256 KB) |

## Status

Compiles without warnings with GCC 9. The image has been run in Renode: two boards provision, find each other and exchange
acknowledged, fragmented messages through models of the SX1276 and the SX1262. **It has not been run on a physical board yet**, and the
SPI slave port could not be emulated.

Check the radio rules of your country before connecting an antenna.

GPL-2.0-or-later. CMSIS and HAL keep the licences of ARM and STMicroelectronics.
