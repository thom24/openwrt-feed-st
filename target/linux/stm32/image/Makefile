# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2024 Bootlin
#

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/image.mk

define Build/boot-img-ext4
	rm -fR $@.boot
	mkdir -p $@.boot
	$(foreach dts,$(DEVICE_DTS), $(CP) $(KDIR)/image-$(dts).dtb $@.boot/$(dts).dtb;)
	$(CP) $(IMAGE_KERNEL) $@.boot/$(KERNEL_IMG)
	$(INSTALL_DIR) $@.boot/extlinux
	$(CP) ./extlinux.conf $@.boot/extlinux/
	$(SED) 's/@KERNEL@/$(KERNEL_IMG)/' $@.boot/extlinux/extlinux.conf
	$(SED) 's/@DEVICE@/$(DEVICE_NAME)/' $@.boot/extlinux/extlinux.conf
	$(SED) 's/@DTS@/$(DEVICE_DTS)/' $@.boot/extlinux/extlinux.conf
	$(SED) 's/@ROOT@/PARTUUID=$(shell echo $(IMG_PART_DISKGUID) | sed 's/00$$/$(if $(1),$(1),05)/')/' $@.boot/extlinux/extlinux.conf
	$(SED) 's/@BOOTARGS@/$(BOOTARGS)/' $@.boot/extlinux/extlinux.conf

	make_ext4fs -J -L kernel -l $(CONFIG_TARGET_KERNEL_PARTSIZE)M \
		$(if $(SOURCE_DATE_EPOCH),-T $(SOURCE_DATE_EPOCH)) \
		$@.bootimg $@.boot
endef

define Build/sdcard-img
	GUID=$(IMG_PART_DISKGUID) ./gen_stm32_sdcard_img.sh \
	     $@ $(STAGING_DIR_IMAGE)/tf-a-$(DEVICE_NAME).stm32 \
	     $(STAGING_DIR_IMAGE)/fip-$(DEVICE_NAME).bin $@.bootimg $(IMAGE_ROOTFS) \
	     $(ENV_SIZE) $(CONFIG_TARGET_KERNEL_PARTSIZE) $(CONFIG_TARGET_ROOTFS_PARTSIZE)
endef

define Build/emmc-img
	EMMC=1 GUID=$(IMG_PART_DISKGUID) ./gen_stm32_sdcard_img.sh \
	     $@ \
	     $(STAGING_DIR_IMAGE)/fip-$(DEVICE_NAME)-emmc.bin $@.bootimg $(IMAGE_ROOTFS) \
	     $(ENV_SIZE) $(CONFIG_TARGET_KERNEL_PARTSIZE) $(CONFIG_TARGET_ROOTFS_PARTSIZE)
endef

define Device/EmmcImage
  IMAGES += emmc-factory.img.gz emmc-sysupgrade.img.gz
  ARTIFACTS += emmc-tf-a.stm32
  ARTIFACT/emmc-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-$$(DEVICE_NAME)-emmc.stm32
  IMAGE/emmc-factory.img.gz := boot-img-ext4 04 | emmc-img | libdeflate-gzip
  IMAGE/emmc-sysupgrade.img.gz := boot-img-ext4 04 | emmc-img | libdeflate-gzip | append-metadata
endef

define Device/Default
  PROFILES := Default
  DEVICE_VENDOR := STMicroelectronics
  IMAGES := sdcard-factory.img.gz sdcard-sysupgrade.img.gz
  IMAGE/sdcard-factory.img.gz := boot-img-ext4 05 | sdcard-img | libdeflate-gzip
  IMAGE/sdcard-sysupgrade.img.gz := boot-img-ext4 05 | sdcard-img | libdeflate-gzip | append-metadata
  KERNEL := kernel-bin
  DEVICE_DTS_DIR:= $(DTS_DIR)/st
  ENV_SIZE := 0x4000
  DEVICE_PACKAGES := kmod-usb2 \
		     kmod-usb-storage \
		     kmod-usb-ledtrig-usbport \
		     -mtd
  BOOTARGS := fw_devlink=on
endef

define Device/stm32mp1
  KERNEL_NAME := zImage
  KERNEL_IMG := zImage
  DEVICE_PACKAGES += kmod-brcmfmac \
		     murata-firmware-43430-sdio \
		     murata-nvram-43430-sdio \
		     wpad-basic-mbedtls \
		     kmod-phy-stm32-usbphyc
endef

define Device/stm32mp2
  KERNEL_NAME := Image.gz
  KERNEL_IMG := Image.gz
  BOOTARGS += console=ttySTM0,115200n8 fw_devlink.sync_state=timeout
  DEVICE_PACKAGES += kmod-usb-stm32-usbh \
		     kmod-usb-dwc3-stm32
endef

STM32MP2_WIFI:= kmod-brcmfmac \
		murata-firmware-43439-sdio \
		murata-nvram-43439-sdio \
		wpad-basic-mbedtls

define Device/stm32mp157f-dk2
  $(call Device/stm32mp1)
  DEVICE_MODEL := STM32MP157F-DK2
  DEVICE_DTS := stm32mp157f-dk2
  SUPPORTED_DEVICES := st,stm32mp157f-dk2
  ARTIFACTS += usb-tf-a.stm32 usb-fip.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp157f-dk2-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp157f-dk2-usb.bin
endef

define Device/stm32mp135f-dk
  $(call Device/stm32mp1)
  DEVICE_MODEL := STM32MP135F-DK
  DEVICE_DTS := stm32mp135f-dk
  SUPPORTED_DEVICES := st,stm32mp135f-dk
  ARTIFACTS += usb-tf-a.stm32 usb-fip.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp135f-dk-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp135f-dk-usb.bin
endef

define Device/stm32mp257f-ev1
  $(call Device/stm32mp2)
  $(call Device/EmmcImage)
  DEVICE_MODEL := STM32MP257F-EV1
  DEVICE_DTS := stm32mp257f-ev1
  SUPPORTED_DEVICES := st,stm32mp257f-ev1
  ARTIFACTS += usb-tf-a.stm32 usb-fip.bin usb-fip-ddr.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp257f-ev1-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp257f-ev1-usb.bin
  ARTIFACT/usb-fip-ddr.bin := copy-file $(STAGING_DIR_IMAGE)/fip-ddr-stm32mp257f-ev1-usb.bin
endef

define Device/stm32mp257f-dk
  $(call Device/stm32mp2)
  $(call Device/EmmcImage)
  DEVICE_MODEL := STM32MP257F-DK
  DEVICE_DTS := stm32mp257f-dk
  SUPPORTED_DEVICES := st,stm32mp257f-dk
  DEVICE_PACKAGES += $(STM32MP2_WIFI)
  ARTIFACTS += usb-tf-a.stm32 usb-fip.bin usb-fip-ddr.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp257f-dk-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp257f-dk-usb.bin
  ARTIFACT/usb-fip-ddr.bin := copy-file $(STAGING_DIR_IMAGE)/fip-ddr-stm32mp257f-dk-usb.bin
endef

define Device/stm32mp235f-dk
  $(call Device/stm32mp2)
  $(call Device/EmmcImage)
  DEVICE_MODEL := STM32MP235F-DK
  DEVICE_DTS := stm32mp235f-dk
  SUPPORTED_DEVICES := st,stm32mp235f-dk
  DEVICE_PACKAGES += $(STM32MP2_WIFI)
  ARTIFACTS += usb-tf-a.stm32 usb-fip.bin usb-fip-ddr.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp235f-dk-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp235f-dk-usb.bin
  ARTIFACT/usb-fip-ddr.bin := copy-file $(STAGING_DIR_IMAGE)/fip-ddr-stm32mp235f-dk-usb.bin
endef

define Device/stm32mp215f-dk
  $(call Device/stm32mp2)
  DEVICE_MODEL := STM32MP215F-DK
  DEVICE_DTS := stm32mp215f-dk
  SUPPORTED_DEVICES := st,stm32mp215f-dk
  ARTIFACTS := usb-tf-a.stm32 usb-fip.bin usb-fip-ddr.bin
  ARTIFACT/usb-tf-a.stm32 := copy-file $(STAGING_DIR_IMAGE)/tf-a-stm32mp215f-dk-usb.stm32
  ARTIFACT/usb-fip.bin := copy-file $(STAGING_DIR_IMAGE)/fip-stm32mp215f-dk-usb.bin
  ARTIFACT/usb-fip-ddr.bin := copy-file $(STAGING_DIR_IMAGE)/fip-ddr-stm32mp215f-dk-usb.bin
endef

ifeq ($(SUBTARGET),stm32mp1)
  TARGET_DEVICES += \
		    stm32mp157f-dk2 \
		    stm32mp135f-dk
endif

ifeq ($(SUBTARGET),stm32mp2)
  TARGET_DEVICES += \
		    stm32mp257f-ev1 \
		    stm32mp257f-dk \
		    stm32mp235f-dk \
		    stm32mp215f-dk
endif

include demo.mk

$(eval $(call BuildImage))
