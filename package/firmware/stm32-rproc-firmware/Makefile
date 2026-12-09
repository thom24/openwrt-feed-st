#
# Copyright (C) 2025 Bootlin
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=stm32-rproc-firmware
PKG_VERSION:=1.4.0
PKG_RELEASE:=1

PKG_MAINTAINER:=Thomas Richard <thomas.richard@bootlin.com>

include $(INCLUDE_DIR)/package.mk

define Package/stm32-rproc-firmware/Default
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=UCSI firmware for Cortex M33
  DEPENDS:=@TARGET_stm32 +rproc
endef

define Package/stm32-rproc-firmware/description
Firmware for the Cortex-M33 provided by the STM32CubeMP2 project
(https://github.com/STMicroelectronics/STM32CubeMP2).
This firmware images are not compiled within the OpenWrt environment. Instead,
they are sourced from the STM32MP2 OpenSTLinux Starter Package
(https://www.st.com/en/embedded-software/stm32mp2starter.html).
Package version 1.4.0 is the version used by ST BSPv7.0.
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp257f-dk)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1 \
	    stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the UCSI firmware for the stm32mp257f-dk.
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp257f-ev1)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk \
	    stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the UCSI firmware for the stm32mp257f-ev1.
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp235f-dk)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk \
	    stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the UCSI firmware for the stm32mp235f-dk.
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp257f-dk)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1 \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the OpenAMP TTY firmware for the stm32mp257f-dk.
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp257f-ev1)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the OpenAMP TTY firmware for the stm32mp257f-ev1.
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp235f-dk)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1 \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the OpenAMP TTY firmware for the stm32mp235f-dk.
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk
  $(call Package/stm32-rproc-firmware/Default)
  TITLE+= (stm32mp235f-dk)
  DEPENDS+=@TARGET_stm32_stm32mp2
  CONFLICT:=stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1 \
	    stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk/description
$(call Package/stm32-rproc-firmware/description)
This variant provides the OpenAMP TTY firmware for the stm32mp215f-dk.
endef

define Build/Compile
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-dk
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp257f-dk/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-dk
	$(LN) \
		stm32mp257f-dk/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/USBPD_DRP_UCSI_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-ev1
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp257f-ev1/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-ev1
	$(LN) \
		stm32mp257f-ev1/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/USBPD_DRP_UCSI_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp235f-dk
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp235f-dk/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp235f-dk
	$(LN) \
		stm32mp235f-dk/USBPD_DRP_UCSI_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/USBPD_DRP_UCSI_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-dk
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp257f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-dk
	$(LN) \
		stm32mp257f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/OpenAMP_TTY_echo_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-ev1
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp257f-ev1/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp257f-ev1
	$(LN) \
		stm32mp257f-ev1/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/OpenAMP_TTY_echo_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp235f-dk
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp235f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp235f-dk
	$(LN) \
		stm32mp235f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/OpenAMP_TTY_echo_CM33_NonSecure.elf
endef

define Package/stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk/install
	$(INSTALL_DIR) $(1)/lib/firmware/stm32/stm32mp2/stm32mp215f-dk
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/stm32mp2/stm32mp215f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/stm32mp215f-dk
	$(LN) \
		stm32mp215f-dk/OpenAMP_TTY_echo_CM33_NonSecure.elf \
		$(1)/lib/firmware/stm32/stm32mp2/OpenAMP_TTY_echo_CM33_NonSecure.elf
endef

$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-dk))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-ucsi-stm32mp257f-ev1))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-ucsi-stm32mp235f-dk))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-dk))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp257f-ev1))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp235f-dk))
$(eval $(call BuildPackage,stm32-rproc-firmware-stm32mp2-openamp-tty-stm32mp215f-dk))
