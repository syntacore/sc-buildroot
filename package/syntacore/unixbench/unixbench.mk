################################################################################
#
# UnixBench
#
################################################################################

UNIXBENCH_VERSION = e477bc034137f994f2bbaba52952ca6e1de53856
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
