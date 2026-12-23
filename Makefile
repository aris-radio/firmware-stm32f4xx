# ARISR firmware for the STM32F411 module (hardware-stm32f4xx)
VERSION     = $(shell cat .version)
PROJECT     = arisr-stm32f411-$(VERSION)
CPU         = cortex-m4
MCU         = stm32f411xe
# MHz of the crystal: 8 in the ARIS boards, 25 in many Black Pill
HSE        ?= 8
ifneq ($(HSE),8)
PROJECT    := $(PROJECT)-crystal$(HSE)
endif
FAMILY      = stm32f4xx
LDSCRIPT    = cmsis/linker/arisr_f411.ld
HAL_MODULES = hal hal_cortex hal_rcc hal_rcc_ex hal_gpio hal_flash hal_flash_ex hal_flash_ramfunc
DEFS        = -DARISR_MAX_PEERS=64 -DARISR_TX_SLOTS=4 -DARISR_RX_SLOTS=6 -DARISR_AIRQ=12 -DHSE_VALUE=$(HSE)000000U
CORE       ?= $(firstword $(wildcard ../firmware-core lib/firmware-core) lib/firmware-core)
PROTO      ?= $(firstword $(wildcard ../lib-protoarisr-c lib/lib-protoarisr-c) lib/lib-protoarisr-c)

all:
-include $(CORE)/port/stm32/stm32.mk
ifeq ($(wildcard $(CORE)/port/stm32/stm32.mk),)
all:
	@echo "Missing libraries: run ./lib/configure.sh"; exit 1
endif
