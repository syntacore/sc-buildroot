################################################################################
#
# sc-miniboot
#
################################################################################

SC_MINIBOOT_VERSION = 37b7595845b34320cfb853743bc829afa0ba3f73
SC_MINIBOOT_SITE = $(call github,syntacore,miniboot,$(SC_MINIBOOT_VERSION))

SC_MINIBOOT_LICENSE_FILES = LICENSE
SC_MINIBOOT_LICENSE = Apache-2.0
SC_MINIBOOT_INSTALL_IMAGES = YES
SC_MINIBOOT_INSTALL_TARGET = NO

SC_MINIBOOT_PLATFORM = $(call qstrip,$(BR2_TARGET_SC_MINIBOOT_PLATFORM))

SC_MINIBOOT_CONF_ENV = \
	SC_GCC_PATH=$(TOOLCHAIN_EXTERNAL_INSTALL_DIR)/riscv-gcc \
	SC_HAL_PATH=$(TOOLCHAIN_EXTERNAL_INSTALL_DIR)/workspace/scr-hal


SC_MINIBOOT_CONF_OPTS = \
	-DTOOLCHAIN_FILE=$(TOOLCHAIN_EXTERNAL_INSTALL_DIR)/workspace/cmake-toolchains/riscv64-elf-gcc.cmake \
	-DPLATFORM=$(SC_MINIBOOT_PLATFORM) \
	-DMINIBOOT_GIT_COMMIT=$(SC_MINIBOOT_VERSION) \
	-DPLF_MASTER_HART=$(BR2_TARGET_SC_MINIBOOT_MASTER_HART) \
	-DINSTANT_BOOT=$(if $(BR2_TARGET_SC_MINIBOOT_AUTOSTART),ON,OFF)

define SC_MINIBOOT_INSTALL_IMAGES_CMDS
	$(INSTALL) -d -m 755 $(BINARIES_DIR)/$(SC_MINIBOOT_PLATFORM)/
	$(INSTALL) -D -m 644 $(@D)/miniboot.bin $(BINARIES_DIR)/$(SC_MINIBOOT_PLATFORM)/miniboot.bin
	$(INSTALL) -D -m 644 $(@D)/miniboot.elf $(BINARIES_DIR)/$(SC_MINIBOOT_PLATFORM)/miniboot.elf
endef

$(eval $(cmake-package))
