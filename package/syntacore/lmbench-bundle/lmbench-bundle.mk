################################################################################
#
# lmbench-bundle
#
################################################################################

LMBENCH_BUNDLE_VERSION = 3.0-a9
LMBENCH_BUNDLE_SOURCE = lmbench-$(LMBENCH_BUNDLE_VERSION).tgz
LMBENCH_BUNDLE_SITE = http://downloads.sourceforge.net/project/lmbench/development/lmbench-$(LMBENCH_BUNDLE_VERSION)
LMBENCH_BUNDLE_LICENSE = lmbench license (based on GPL-2.0)
LMBENCH_BUNDLE_LICENSE_FILES = COPYING COPYING-2

LMBENCH_BUNDLE_CFLAGS = $(TARGET_CFLAGS) -std=gnu89

ifeq ($(BR2_PACKAGE_LIBTIRPC),y)
LMBENCH_BUNDLE_DEPENDENCIES += host-pkgconf libtirpc
LMBENCH_BUNDLE_CFLAGS += `$(PKG_CONFIG_HOST_BINARY) --cflags libtirpc`
LMBENCH_BUNDLE_LDLIBS = `$(PKG_CONFIG_HOST_BINARY) --libs libtirpc`
endif

ifeq ($(BR2_TOOLCHAIN_HAS_GCC_BUG_101915),y)
LMBENCH_BUNDLE_CFLAGS += -O0
endif

LMBENCH_BUNDLE_POST_PATCH_HOOKS += UPDATE_CONFIG_HOOK

define LMBENCH_BUNDLE_CONFIGURE_CMDS
	sed -i 's/CFLAGS=/CFLAGS+=/g' $(@D)/src/Makefile
	sed -i '/cd .*doc/d' $(@D)/src/Makefile
	sed -i '/include/d' $(@D)/src/Makefile
	touch $@
endef

# Note: there is a second stage 'make' invocation from the 'scripts/build'
# script. So the variables override below don't take direct effect in
# src/Makefile.
define LMBENCH_BUNDLE_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) CFLAGS="$(LMBENCH_BUNDLE_CFLAGS)" LDLIBS="$(LMBENCH_BUNDLE_LDLIBS)" OS=$(ARCH) CC="$(TARGET_CC)" -C $(@D)/src
endef

define LMBENCH_BUNDLE_INSTALL_TARGET_CMDS
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/opt/lmbench/bin
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/opt/lmbench/src
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/opt/lmbench/results
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/opt/lmbench/scripts

	cp -a $(@D)/bin/* $(TARGET_DIR)/opt/lmbench/bin/
	cp -a $(@D)/results/* $(TARGET_DIR)/opt/lmbench/results/
	cp -a $(@D)/scripts/* $(TARGET_DIR)/opt/lmbench/scripts/

	$(TAR) xf $(@D)/src/webpage-lm.tar -C $(TARGET_DIR)/opt/lmbench/src/
endef

$(eval $(generic-package))
