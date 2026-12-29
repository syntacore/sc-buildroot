################################################################################
#
# UnixBench
#
################################################################################

UNIXBENCH_VERSION = 357c27188a54d3963bc4372dc7bf5c545e89e0fd
UNIXBENCH_SITE = $(call github,kdlucas,byte-unixbench,$(UNIXBENCH_VERSION))
UNIXBENCH_LICENSE = GPL-2.0
UNIXBENCH_LICENSE_FILES = LICENSE.txt

define UNIXBENCH_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) CC=$(TARGET_CC) \
		UB_GCC_OPTIONS="-O2 -ffast-math" -C $(@D)/UnixBench
endef

define UNIXBENCH_INSTALL_TARGET_CMDS
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/opt/UnixBench/pgms
	cp -a $(@D)/UnixBench/pgms/* $(TARGET_DIR)/opt/UnixBench/pgms/
endef

$(eval $(generic-package))
