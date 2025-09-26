################################################################################
#
# sc-philosophers
#
################################################################################

SC_PHILOSOPHERS_VERSION = 6410f006296f129c1eee5df75bf044f2b4eb4ef3
SC_PHILOSOPHERS_SITE = https://github.com/syntacore/dining-philosophers
SC_PHILOSOPHERS_SITE_METHOD = git

SC_PHILOSOPHERS_LICENSE = MIT
SC_PHILOSOPHERS_LICENSE_FILES = LICENSE

SC_PHILOSOPHERS_INSTALL_STAGING = NO
SC_PHILOSOPHERS_INSTALL_TARGET = YES

define SC_PHILOSOPHERS_INSTALL_TARGET_CMDS
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/usr/bin
	$(INSTALL) -D -m 0755 $(@D)/philosophers $(TARGET_DIR)/usr/bin/philosophers
endef

$(eval $(cmake-package))
