#
# Copyright (C) 2024 Bootlin
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_VERSION:=2.14-stm32mp-r1
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/STMicroelectronics/arm-trusted-firmware.git
PKG_SOURCE_VERSION:=v$(PKG_VERSION)
PKG_MIRROR_HASH:=b19426e112b2e72dc6578f9c8f6ad3b7e3c4a1e183cd9bf01a84bea3d394757a

PKG_MAINTAINER:=Thomas Richard <thomas.richard@bootlin.com>

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/trusted-firmware-a.mk
include $(INCLUDE_DIR)/package.mk

define Trusted-Firmware-A/Default
  BUILD_TARGET:=stm32
  BUILD_DEVICES:=$(1) $(1)-demo
  DEPENDS:=+u-boot-$(1) +optee-os-$(1)
  DTB_FILE_NAME:=$(1).dtb
  TFA_BOARD:=$(1)
endef

define Trusted-Firmware-A/stm32mp1
  BUILD_SUBTARGET:=stm32mp1
  PLAT:=stm32mp1
  MAKE_ARGS:=BL32_EXTRA2=$(STAGING_DIR_IMAGE)/$$(TFA_BOARD)-tee-pageable_v2.bin \
	     STM32MP1_OPTEE_IN_SYSRAM=1 \
	     ARM_ARCH_MAJOR=7
endef

define Trusted-Firmware-A/stm32mp2
  BUILD_SUBTARGET:=stm32mp2
  PLAT:=stm32mp2
  METADATA:=1
  MAKE_ARGS:=ARM_ARCH_MAJOR=8
endef

define Trusted-Firmware-A/stm32mp157f-dk2
  $(call Trusted-Firmware-A/stm32mp1)
  NAME:=STM32MP157F-DK2
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp157f-dk2-usb
  $(call Trusted-Firmware-A/Default,stm32mp157f-dk2)
  $(call Trusted-Firmware-A/stm32mp1)
  NAME:=STM32MP157F-DK2
  TFA_BOOT:=usb
endef

define Trusted-Firmware-A/stm32mp135f-dk
  $(call Trusted-Firmware-A/stm32mp1)
  NAME:=STM32MP135F-DK
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp135f-dk-usb
  $(call Trusted-Firmware-A/Default,stm32mp135f-dk)
  $(call Trusted-Firmware-A/stm32mp1)
  NAME:=STM32MP135F-DK
  TFA_BOOT:=usb
endef

define Trusted-Firmware-A/stm32mp257f-ev1
  $(call Trusted-Firmware-A/stm32mp2)
  NAME:=STM32MP257F-EV1
  MAKE_ARGS += STM32MP_DDR4_TYPE=1
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp257f-ev1-emmc
  $(call Trusted-Firmware-A/Default,stm32mp257f-ev1)
  $(call Trusted-Firmware-A/stm32mp257f-ev1)
  TFA_BOOT:=emmc
endef

define Trusted-Firmware-A/stm32mp257f-ev1-usb
  $(call Trusted-Firmware-A/Default,stm32mp257f-ev1)
  $(call Trusted-Firmware-A/stm32mp257f-ev1)
  TFA_BOOT:=usb
endef

define Trusted-Firmware-A/stm32mp257f-dk
  $(call Trusted-Firmware-A/stm32mp2)
  NAME:=STM32MP257F-DK
  MAKE_ARGS += STM32MP_LPDDR4_TYPE=1
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp257f-dk-emmc
  $(call Trusted-Firmware-A/Default,stm32mp257f-dk)
  $(call Trusted-Firmware-A/stm32mp257f-dk)
  TFA_BOOT:=emmc
endef

define Trusted-Firmware-A/stm32mp257f-dk-usb
  $(call Trusted-Firmware-A/Default,stm32mp257f-dk)
  $(call Trusted-Firmware-A/stm32mp257f-dk)
  TFA_BOOT:=usb
endef

define Trusted-Firmware-A/stm32mp235f-dk
  $(call Trusted-Firmware-A/stm32mp2)
  NAME:=STM32MP235F-DK
  MAKE_ARGS += STM32MP_LPDDR4_TYPE=1
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp235f-dk-emmc
  $(call Trusted-Firmware-A/Default,stm32mp235f-dk)
  $(call Trusted-Firmware-A/stm32mp235f-dk)
  TFA_BOOT:=emmc
endef

define Trusted-Firmware-A/stm32mp235f-dk-usb
  $(call Trusted-Firmware-A/Default,stm32mp235f-dk)
  $(call Trusted-Firmware-A/stm32mp235f-dk)
  TFA_BOOT:=usb
endef

define Trusted-Firmware-A/stm32mp215f-dk
  $(call Trusted-Firmware-A/stm32mp2)
  NAME:=STM32MP215F-DK
  MAKE_ARGS += STM32MP_LPDDR4_TYPE=1
  TFA_BOOT:=sdmmc
endef

define Trusted-Firmware-A/stm32mp215f-dk-usb
  $(call Trusted-Firmware-A/Default,stm32mp215f-dk)
  $(call Trusted-Firmware-A/stm32mp215f-dk)
  TFA_BOOT:=usb
endef

TFA_TARGETS := \
	       stm32mp157f-dk2 \
	       stm32mp157f-dk2-usb \
	       stm32mp135f-dk \
	       stm32mp135f-dk-usb \
	       stm32mp257f-ev1 \
	       stm32mp257f-ev1-emmc \
	       stm32mp257f-ev1-usb \
	       stm32mp257f-dk \
	       stm32mp257f-dk-emmc \
	       stm32mp257f-dk-usb \
	       stm32mp235f-dk \
	       stm32mp235f-dk-emmc \
	       stm32mp235f-dk-usb \
	       stm32mp215f-dk \
	       stm32mp215f-dk-usb

TFA_MAKE_FLAGS += \
		$(if $(CONFIG_aarch64), ARCH=aarch64 SPD=opteed, ARCH=aarch32 AARCH32_SP=optee) \
		BL32=$(STAGING_DIR_IMAGE)/$(TFA_BOARD)-tee-header_v2.bin \
		BL32_EXTRA1=$(STAGING_DIR_IMAGE)/$(TFA_BOARD)-tee-pager_v2.bin \
		BL33=$(STAGING_DIR_IMAGE)/$(TFA_BOARD)-u-boot.bin \
		BL33_CFG=$(STAGING_DIR_IMAGE)/$(TFA_BOARD)-u-boot.dtb \
		DTB_FILE_NAME=$(DTB_FILE_NAME) \
		$(if $(filter usb,$(TFA_BOOT)), STM32MP_USB_PROGRAMMER=1) \
		$(if $(filter sdmmc,$(TFA_BOOT)), STM32MP_SDMMC=1) \
		$(if $(filter emmc,$(TFA_BOOT)), STM32MP_EMMC=1) \
		TARGET_BOARD="" \
		$(MAKE_ARGS) \
		all fip

define Package/trusted-firmware-a/install
	$(INSTALL_DIR) $(STAGING_DIR_IMAGE)
	$(CP) $(PKG_BUILD_DIR)/build/$(PLAT)/release/tf-a-$(TFA_BOARD).stm32 \
		$(STAGING_DIR_IMAGE)/tf-a-$(BUILD_VARIANT).stm32
	$(CP) $(PKG_BUILD_DIR)/build/$(PLAT)/release/fip.bin \
		$(STAGING_DIR_IMAGE)/fip-$(BUILD_VARIANT).bin
	$(if $(and $(filter usb,$(TFA_BOOT)),$(filter stm32mp2,$(PLAT))), \
		$(CP) $(PKG_BUILD_DIR)/build/$(PLAT)/release/fip-ddr.bin \
			$(STAGING_DIR_IMAGE)/fip-ddr-$(BUILD_VARIANT).bin)
endef

$(eval $(call BuildPackage/Trusted-Firmware-A))
