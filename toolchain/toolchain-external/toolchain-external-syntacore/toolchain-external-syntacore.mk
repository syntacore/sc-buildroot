################################################################################
#
# toolchain-external-syntacore
#
################################################################################

define TOOLCHAIN_EXTERNAL_SYNTACORE_RENAME_GDBSERVER
	$(Q)$(call MESSAGE,"Fixing up SC-DT gdbserver filename")
	$(Q)ARCH_SYSROOT_DIR="$(call toolchain_find_sysroot,$(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS))" ; \
	install -m 0755 -D $${ARCH_SYSROOT_DIR}/usr/bin/$(BR2_ARCH)-unknown-linux-gnu-gdbserver \
		$${ARCH_SYSROOT_DIR}/usr/bin/gdbserver
endef

TOOLCHAIN_EXTERNAL_SYNTACORE_PRE_PATCH_HOOKS += \
	TOOLCHAIN_EXTERNAL_SYNTACORE_RENAME_GDBSERVER

$(eval $(toolchain-external-package))
