# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2024 Bootlin

define KernelPackage/adc-typec
  TITLE:=ADC based Type-C controller Driver
  KCONFIG:=CONFIG_TYPEC_ADC \
	   CONFIG_POWER_SUPPLY=y
  FILES=$(LINUX_DIR)/drivers/usb/typec/adc_typec.ko
  AUTOLOAD:=$(call AutoProbe,adc_typec)
  $(call AddDepends/iio,+kmod-typec)
endef

$(eval $(call KernelPackage,adc-typec))


define KernelPackage/bxcan
  TITLE:=STM32 Basic Extended CAN (bxCAN) devices
  KCONFIG:=CONFIG_CAN_BXCAN
  FILES=$(LINUX_DIR)/drivers/net/can/bxcan.ko
  AUTOLOAD:=$(call AutoProbe,bxcan)
  $(call AddDepends/can,@TARGET_stm32)
endef

$(eval $(call KernelPackage,bxcan))


define KernelPackage/drm-dw-mipi-dsi
  SUBMENU:=$(VIDEO_MENU)
  TITLE:=Synopsis Designware MIPI DSI
  DEPENDS:=@DISPLAY_SUPPORT +kmod-drm +kmod-drm-kms-helper
  KCONFIG:=CONFIG_DRM_DW_MIPI_DSI
  FILES:=$(LINUX_DIR)/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.ko
  AUTOLOAD:=$(call AutoProbe,dw-mipi-dsi)
endef

$(eval $(call KernelPackage,drm-dw-mipi-dsi))


define KernelPackage/drm-panel-rocktech-hx8394
  SUBMENU:=$(VIDEO_MENU)
  TITLE:=Rocktech HX8394 720x1280 DSI video mode panel
  DEPENDS:=@DISPLAY_SUPPORT +kmod-drm +kmod-backlight kmod-drm-stm
  KCONFIG:=CONFIG_DRM_PANEL_ROCKTECH_HX8394
  FILES=$(LINUX_DIR)/drivers/gpu/drm/panel/panel-rocktech-hx8394.ko
  AUTOLOAD:=$(call AutoProbe,panel-rocktech-hx8394)
endef

$(eval $(call KernelPackage,drm-panel-rocktech-hx8394))


define KernelPackage/drm-stm
  SUBMENU:=$(VIDEO_MENU)
  TITLE:=DRM Support for STMicroelectronics SoC Series
  DEPENDS:=@DISPLAY_SUPPORT +kmod-drm +kmod-drm-kms-helper +kmod-drm-dma-helper +kmod-drm-dw-mipi-dsi
  KCONFIG:=CONFIG_DRM_STM \
	   CONFIG_DRM_STM_DSI \
	   CONFIG_DRM_STM_LVDS
  FILES=$(LINUX_DIR)/drivers/gpu/drm/stm/stm-drm.ko \
	$(LINUX_DIR)/drivers/gpu/drm/stm/dw_mipi_dsi-stm.ko \
	$(LINUX_DIR)/drivers/gpu/drm/stm/lvds.ko
  AUTOLOAD:=$(call AutoProbe,stm-drm dw_mipi_dsi-stm lvds)
endef

$(eval $(call KernelPackage,drm-stm))


define KernelPackage/mtd-hyperbus
  SUBMENU:=$(OTHER_MENU)
  TITLE:=HyberBus support
  KCONFIG:=CONFIG_MTD_HYPERBUS
  FILES=$(LINUX_DIR)/drivers/mtd/hyperbus/hyperbus.ko
  AUTOLOAD:=$(call AutoProbe, hyperbus)
endef

$(eval $(call KernelPackage,mtd-hyperbus))


define KernelPackage/iio-rescale
  SUBMENU:=$(IIO_MENU)
  TITLE:=IIO rescale
  KCONFIG:=CONFIG_IIO_RESCALE
  FILES:=$(LINUX_DIR)/drivers/iio/afe/iio-rescale.ko
  AUTOLOAD:=$(call AutoLoad,55,iio-rescale)
  $(call AddDepends/iio)
endef

$(eval $(call KernelPackage,iio-rescale))


define KernelPackage/industrialio-backend
  TITLE:=IIO Backend support
  KCONFIG=CONFIG_IIO_BACKEND
  FILES:=$(LINUX_DIR)/drivers/iio/industrialio-backend.ko
  AUTOLOAD:=$(call AutoProbe,industrialio-backend)
  $(call AddDepends/iio)
endef

$(eval $(call KernelPackage,industrialio-backend))


define KernelPackage/input-touchscreen-edt-ft5x06
  SUBMENU:=$(INPUT_MODULES_MENU)
  TITLE:=EDT FT5x06 and Focaltech FT6236 based touchscreens
  DEPENDS:=+kmod-i2c-core \
	   +kmod-input-core \
	   +kmod-regmap-i2c \
	   +kmod-drm-mipi-dsi
  KCONFIG:= \
	CONFIG_INPUT_TOUCHSCREEN=y \
	CONFIG_TOUCHSCREEN_EDT_FT5X06
  FILES:=$(LINUX_DIR)/drivers/input/touchscreen/edt-ft5x06.ko
  AUTOLOAD:=$(call AutoProbe,edt-ft5x06)
endef

define KernelPackage/input-touchscreen-edt-ft5x06/description
  Kernel module for EDT FT5206, FT5306, FT5406, FT5506, Evervision FT5726 \
  and Focaltech FT6236 based touchscreens
endef

$(eval $(call KernelPackage,input-touchscreen-edt-ft5x06))


define KernelPackage/i2c-rpmsg
  SUBMENU:=$(I2C_MENU)
  TITLE:=RPMSG I2C driver
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg
  KCONFIG:=CONFIG_I2C_RPMSG
  FILES:=$(LINUX_DIR)/drivers/i2c/busses/i2c-rpmsg.ko
  AUTOLOAD:=$(call AutoProbe,i2c-rpmsg)
endef

$(eval $(call KernelPackage,i2c-rpmsg))


define KernelPackage/nvmem-stm32-romem
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 factory-programmed memory support
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_NVMEM_STM32_ROMEM
  FILES:=$(LINUX_DIR)/drivers/nvmem/nvmem_stm32_romem.ko
  AUTOLOAD:=$(call AutoProbe,nvmem-stm32-romem)
endef

$(eval $(call KernelPackage,nvmem-stm32-romem))


define KernelPackage/nvmem-stm32-tamp
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STMicroelectronics STM32 TAMP backup registers support
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_NVMEM_STM32_TAMP
  FILES:=$(LINUX_DIR)/drivers/nvmem/nvmem_stm32_tamp_nvram.ko
  AUTOLOAD:=$(call AutoProbe,nvmem_stm32_tamp_nvram)
endef

$(eval $(call KernelPackage,nvmem-stm32-tamp))


define KernelPackage/pcie-stm32-host
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STMicroelectronics PCIe Controller Host Mode for STM32 MP25
  DEPENDS:=@PCI_SUPPORT @TARGET_stm32_stm32mp2
  KCONFIG:=CONFIG_PCIE_STM32_HOST \
	   CONFIG_PCIE_DW_DEBUGFS=n
  FILES:=$(LINUX_DIR)/drivers/pci/controller/dwc/pcie-stm32.ko
  AUTOLOAD:=$(call AutoProbe,pcie-stm32)
endef

$(eval $(call KernelPackage,pcie-stm32-host))


define KernelPackage/phy-stm32-usbphyc
  TITLE:=STM32 USB HS PHY Controller driver
  DEPENDS:=@TARGET_stm32
  SUBMENU:=$(USB_MENU)
  KCONFIG:=CONFIG_PHY_STM32_USBPHYC
  FILES:=$(LINUX_DIR)/drivers/phy/st/phy-stm32-usbphyc.ko
  AUTOLOAD:=$(call AutoProbe,phy-stm32-usbphyc,)
endef

define KernelPackage/phy-stm32-usbphyc/description
  Kernel module for STM32 USB HS PHY Controller
endef

$(eval $(call KernelPackage,phy-stm32-usbphyc))


define KernelPackage/remoteproc-srm-core
  SUBMENU:=$(OTHER_MENU)
  TITLE:=Remoteproc System Resource Manager core
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg
  KCONFIG:=CONFIG_REMOTEPROC_SRM_CORE
  FILES:=$(LINUX_DIR)/drivers/remoteproc/rproc_srm_core.ko
  AUTOLOAD:=$(call AutoProbe,rproc_srm_core)
endef

$(eval $(call KernelPackage,remoteproc-srm-core))


define KernelPackage/remoteproc-srm-dev
  SUBMENU:=$(OTHER_MENU)
  TITLE:=Remoteproc System Resource Manager device
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-remoteproc-srm-core
  KCONFIG:=CONFIG_REMOTEPROC_SRM_DEV
  FILES:=$(LINUX_DIR)/drivers/remoteproc/rproc_srm_dev.ko
  AUTOLOAD:=$(call AutoProbe,rproc_srm_dev)
endef

$(eval $(call KernelPackage,remoteproc-srm-dev))


define KernelPackage/rpmsg
  TITLE:=Virtio RPMSG bus driver
  DEPENDS:=@TARGET_stm32_stm32mp2
  HIDDEN:=1
  KCONFIG:=CONFIG_RPMSG \
	   CONFIG_RPMSG_TTY=n \
	   CONFIG_RPMSG_CHAR=n \
	   CONFIG_RPMSG_CTRL=n
  FILES:=$(LINUX_DIR)/drivers/rpmsg/rpmsg_core.ko
  AUTOLOAD:=$(call AutoProbe,rpmsg_core)
endef

$(eval $(call KernelPackage,rpmsg))


define KernelPackage/rpmsg-irq
  SUBMENU:=$(OTHER_MENU)
  TITLE:=RPMSG irq driver
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg
  KCONFIG:=CONFIG_RPMSG_IRQ
  FILES:=$(LINUX_DIR)/drivers/irqchip/irq-rpmsg.ko
  AUTOLOAD:=$(call AutoProbe,irq-rpmsg)
endef

$(eval $(call KernelPackage,rpmsg-irq))


define KernelPackage/rpmsg-ns
  SUBMENU:=$(OTHER_MENU)
  TITLE:=RPMSG name service announcement
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg
  KCONFIG:=CONFIG_RPMSG_NS
  FILES:=$(LINUX_DIR)/drivers/rpmsg/rpmsg_ns.ko
  AUTOLOAD:=$(call AutoProbe,rpmsg_ns)
endef

$(eval $(call KernelPackage,rpmsg-ns))


define KernelPackage/rpmsg-tty
  SUBMENU:=$(OTHER_MENU)
  TITLE:=RPMSG tty driver
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg
  KCONFIG:=CONFIG_RPMSG_TTY
  FILES:=$(LINUX_DIR)/drivers/tty/rpmsg_tty.ko
  AUTOLOAD:=$(call AutoProbe,rpmsg_tty)
endef

$(eval $(call KernelPackage,rpmsg-tty))


define KernelPackage/scmi-hwmon
  TITLE:=ARM SCMI Sensors
  KCONFIG:=CONFIG_SENSORS_ARM_SCMI
  FILES:=$(LINUX_DIR)/drivers/hwmon/scmi-hwmon.ko
  AUTOLOAD:=$(call AutoProbe,scmi-hwmon)
  $(call AddDepends/hwmon,@TARGET_stm32 +kmod-thermal)
endef

$(eval $(call KernelPackage,scmi-hwmon))


define KernelPackage/scmi-iio
  TITLE:=IIO SCMI
  KCONFIG=CONFIG_IIO_SCMI
  FILES:=$(LINUX_DIR)/drivers/iio/common/scmi_sensors/scmi_iio.ko
  AUTOLOAD:=$(call AutoProbe,scmi_iio)
  $(call AddDepends/iio,@TARGET_stm32 +kmod-iio-kfifo-buf)
endef

$(eval $(call KernelPackage,scmi-iio))


define KernelPackage/sound-soc-stm32-dfsdm
  TITLE:=SoC Audio support for STM32 DFSDM
  KCONFIG:=CONFIG_SND_SOC_STM32_DFSDM
  FILES:=$(LINUX_DIR)/sound/soc/stm/stm32_adfsdm.ko
  AUTOLOAD:=$(call AutoProbe,stm32_adfsdm)
  $(call AddDepends/sound,@TARGET_stm32 +kmod-sound-soc-core +kmod-stm32-dfsdm-adc +kmod-industrialio-buffer-cb)
endef

$(eval $(call KernelPackage,sound-soc-stm32-dfsdm))


define KernelPackage/sound-soc-stm32-i2s
  TITLE:=STM32 I2S interface (SPI/I2S block) support
  KCONFIG:=CONFIG_SND_SOC_STM32_I2S
  FILES:=$(LINUX_DIR)/sound/soc/stm/snd-soc-stm32-i2s.ko
  AUTOLOAD:=$(call AutoProbe,snd-soc-stm32-i2s)
  $(call AddDepends/sound,@TARGET_stm32 +kmod-sound-soc-core)
endef

$(eval $(call KernelPackage,sound-soc-stm32-i2s))


define KernelPackage/sound-soc-stm32-mdf
  TITLE:=SoC Audio support for STM32 MDF
  KCONFIG:=CONFIG_SND_SOC_STM32_MDF
  FILES:=$(LINUX_DIR)/sound/soc/stm/stm32_amdf.ko
  $(call AddDepends/sound,@TARGET_stm32_stm32mp2 +kmod-stm32-mdf-adc +kmod-sound-soc-dmic \
	  +kmod-industrialio-buffer-cb)
endef

$(eval $(call KernelPackage,sound-soc-stm32-mdf))


define KernelPackage/sound-soc-stm32-sai
  TITLE:=STM32 SAI interface (Serial Audio Interface) support
  KCONFIG:=CONFIG_SND_SOC_STM32_SAI
  FILES:=$(LINUX_DIR)/sound/soc/stm/snd-soc-stm32-sai-sub.ko \
	 $(LINUX_DIR)/sound/soc/stm/snd-soc-stm32-sai.ko
  AUTOLOAD:=$(call AutoProbe,snd-soc-stm32-sai-sub snd-soc-stm32-sai)
  $(call AddDepends/sound,@TARGET_stm32 +kmod-sound-soc-core)
endef

$(eval $(call KernelPackage,sound-soc-stm32-sai))


define KernelPackage/sound-soc-stm32-spdifrx
  TITLE:=STM32 S/PDIF receiver (SPDIFRX) support
  KCONFIG:=CONFIG_SND_SOC_STM32_SPDIFRX
  FILES:=$(LINUX_DIR)/sound/soc/stm/snd-soc-stm32-spdifrx.ko
  AUTOLOAD:=$(call AutoProbe,snd-soc-stm32-spdifrx)
  $(call AddDepends/sound,@TARGET_stm32 +kmod-sound-soc-core)
endef

$(eval $(call KernelPackage,sound-soc-stm32-spdifrx))


define KernelPackage/sound-soc-wm8994
  TITLE:=Wolfson Microelectronics WM8994 codec
  KCONFIG:=CONFIG_SND_SOC_WM8994
  FILES:=$(LINUX_DIR)/sound/soc/codecs/snd-soc-wm8994.ko
  AUTOLOAD:=$(call AutoProbe,snd-soc-wm8994)
  $(call AddDepends/sound,+kmod-sound-soc-core +kmod-sound-soc-wm-hubs +kmod-i2c-core \
	  +kmod-regmap-i2c)
endef

$(eval $(call KernelPackage,sound-soc-wm8994))


define KernelPackage/sound-soc-wm-hubs
  TITLE:=Wolfson Microelectronics HUBS support
  KCONFIG:=CONFIG_SND_SOC_WM_HUBS
  FILES:=$(LINUX_DIR)/sound/soc/codecs/snd-soc-wm-hubs.ko
  AUTOLOAD:=$(call AutoProbe,snd-soc-wm-hubs)
  $(call AddDepends/sound,+kmod-sound-soc-core)
endef

$(eval $(call KernelPackage,sound-soc-wm-hubs))


define KernelPackage/spi-stm32
  SUBMENU=$(SPI_MENU)
  TITLE:=STM32 SPI controller
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_SPI_STM32 \
	   CONFIG_SPI=y \
	   CONFIG_SPI_MASTER=y \
	   CONFIG_SPI_SLAVE_TIME=n \
	   CONFIG_SPI_SLAVE_SYSTEM_CONTROL=n
  FILES=$(LINUX_DIR)/drivers/spi/spi-stm32.ko
  AUTOLOAD:=$(call AutoProbe,spi-stm32)
endef

define KernelPackage/spi-stm32/description
  SPI driver for STMicroelectronics STM32 SoCs.
endef

$(eval $(call KernelPackage,spi-stm32))


define KernelPackage/spi-stm32-ospi
  SUBMENU=$(SPI_MENU)
  TITLE:=STM32 Octo SPI controller
  DEPENDS:=@TARGET_stm32 +kmod-mtd-hyperbus
  KCONFIG:=CONFIG_SPI_STM32_OSPI \
	   CONFIG_SPI=y \
	   CONFIG_SPI_MASTER
  FILES=$(LINUX_DIR)/drivers/spi/spi-stm32-ospi.ko
  AUTOLOAD:=$(call AutoProbe,spi-stm32-ospi)
endef

define KernelPackage/spi-stm32-ospi/description
  Octo SPI driver for STMicroelectronics STM32 SoCs.
endef

$(eval $(call KernelPackage,spi-stm32-ospi))


define KernelPackage/spi-stm32-qspi
  SUBMENU=$(SPI_MENU)
  TITLE:=STM32 Quad SPI controller
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_SPI_STM32_QSPI \
	   CONFIG_SPI=y \
	   CONFIG_SPI_MASTER=y
  FILES=$(LINUX_DIR)/drivers/spi/spi-stm32-qspi.ko
  AUTOLOAD:=$(call AutoProbe,spi-stm32-qspi)
endef

define KernelPackage/spi-stm32-qspi/description
  Quad SPI driver for STMicroelectronics STM32 SoCs.
endef

$(eval $(call KernelPackage,spi-stm32-qspi))


define KernelPackage/stm32-adc
  TITLE:=STM32 ADC
  KCONFIG:=CONFIG_STM32_ADC_CORE \
	   CONFIG_STM32_ADC
  FILES:=$(LINUX_DIR)/drivers/iio/adc/stm32-adc-core.ko \
	 $(LINUX_DIR)/drivers/iio/adc/stm32-adc.ko
  AUTOLOAD:=$(call AutoProbe,stm32-adc-core stm32-adc)
  $(call AddDepends/iio,@TARGET_stm32 +kmod-stm32-timer-trigger +kmod-industrialio-triggered-buffer)
endef

$(eval $(call KernelPackage,stm32-adc))


define KernelPackage/stm32-crc32
  TITLE:=Support for STM32 crc accelerators
  KCONFIG:=CONFIG_CRYPTO_DEV_STM32_CRC \
	   CONFIG_CRYPTO_HW=y
  FILES:=$(LINUX_DIR)/drivers/crypto/stm32/stm32-crc32.ko
  AUTOLOAD:=$(call AutoProbe,stm32-crc32)
  $(call AddDepends/crypto,@TARGET_stm32 +kmod-crypto-crc32)
endef

$(eval $(call KernelPackage,stm32-crc32))


define KernelPackage/stm32-cryp
  TITLE:=Support for STM32 cryp accelerators
  KCONFIG:=CONFIG_CRYPTO_DEV_STM32_CRYP \
	   CONFIG_CRYPTO_LIB_DES=y
  FILES:=$(LINUX_DIR)/drivers/crypto/stm32/stm32-cryp.ko
  AUTOLOAD:=$(call AutoProbe,stm32-cryp)
  $(call AddDepends/crypto,@TARGET_stm32 +kmod-crypto-hash +kmod-crypto-des +kmod-crypto-engine)
endef

$(eval $(call KernelPackage,stm32-cryp))


define KernelPackage/stm32-dac
  TITLE:=STM32 DAC
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_STM32_DAC_CORE \
	   CONFIG_STM32_DAC
  FILES:=$(LINUX_DIR)/drivers/iio/dac/stm32-dac-core.ko \
	 $(LINUX_DIR)/drivers/iio/dac/stm32-dac.ko
  AUTOLOAD:=$(call AutoProbe,stm32-dac-core stm32-dac)
  $(call AddDepends/iio,@TARGET_stm32)
endef

$(eval $(call KernelPackage,stm32-dac))


define KernelPackage/stm32-csi
  TITLE:=STM32 Camera Serial Interface (CSI) support
  KCONFIG:=CONFIG_VIDEO_STM32_CSI
  FILES:=$(LINUX_DIR)/drivers/media/platform/st/stm32/stm32-csi.ko
  AUTOLOAD:=$(call AutoProbe,stm32-csi)
  $(call AddDepends/video,@TARGET_stm32_stm32mp2 +kmod-video-fwnode)
endef

$(eval $(call KernelPackage,stm32-csi))


define KernelPackage/stm32-dcmi
  TITLE:=STM32 Digital Camera Memory Interface support
  KCONFIG:=CONFIG_VIDEO_STM32_DCMI
  FILES:=$(LINUX_DIR)/drivers/media/platform/st/stm32/stm32-dcmi.ko
  AUTOLOAD:=$(call AutoProbe,stm32-dcmi)
  $(call AddDepends/video,@TARGET_stm32 +kmod-video-videobuf2 +kmod-video-dma-contig +kmod-video-async +kmod-video-fwnode)
endef

$(eval $(call KernelPackage,stm32-dcmi))


define KernelPackage/stm32-dcmipp
  TITLE:=STM32 Digital Camera Memory Interface Pixel Processor (DCMIPP) support
  KCONFIG:=CONFIG_VIDEO_STM32_DCMIPP
  FILES:=$(LINUX_DIR)/drivers/media/platform/st/stm32/stm32-dcmipp/stm32-dcmipp.ko
  AUTOLOAD:=$(call AutoProbe,stm32-dcmipp)
  $(call AddDepends/video,@TARGET_stm32 \
	+kmod-video-vmalloc \
	+kmod-video-dma-contig \
	+kmod-video-fwnode)
endef

$(eval $(call KernelPackage,stm32-dcmipp))


define KernelPackage/stm32-dfsdm-adc
  TITLE:=STM32 DFSDM ADC
  KCONFIG:=CONFIG_STM32_DFSDM_CORE \
	   CONFIG_STM32_DFSDM_ADC
  FILES:=$(LINUX_DIR)/drivers/iio/adc/stm32-dfsdm-core.ko \
	 $(LINUX_DIR)/drivers/iio/adc/stm32-dfsdm-adc.ko
  AUTOLOAD:=$(call AutoProbe,stm32-dfsdm-core stm32-dfsdm-adc)
  $(call AddDepends/iio,@TARGET_stm32 +kmod-stm32-timer-trigger +kmod-industrialio-triggered-buffer \
	  +kmod-industrialio-hw-consumer +kmod-industrialio-backend)
endef

$(eval $(call KernelPackage,stm32-dfsdm-adc))


define KernelPackage/stm32-hash
  SUBMENU:=$(CRYPTO_MENU)
  TITLE:=Support for STM32 hash accelerators
  DEPENDS:=@TARGET_stm32 \
	   +kmod-crypto-md5 \
	   +kmod-crypto-sha1 \
	   +kmod-crypto-sha256 \
	   +kmod-crypto-sha3 \
	   +kmod-crypto-rsa
  KCONFIG:=CONFIG_CRYPTO_DEV_STM32_HASH \
	   CONFIG_CRYPTO_ENGINE=y \
  FILES:=$(LINUX_DIR)/drivers/crypto/stm32/stm32-hash.ko
  AUTOLOAD:=$(call AutoProbe,stm32-hash)
endef

$(eval $(call KernelPackage,stm32-hash))


define KernelPackage/stm32-hog
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 hog
  DEPENDS:=@TARGET_stm32
  KCONFIG:=CONFIG_STM32_HOG
  FILES:=$(LINUX_DIR)/drivers/soc/st/stm32_hog.ko
  AUTOLOAD:=$(call AutoProbe,stm32-hog)
endef

$(eval $(call KernelPackage,stm32-hog))


define KernelPackage/stm32-ipcc
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 IPCC Mailbox
  DEPENDS:=@TARGET_stm32_stm32mp2
  KCONFIG:=CONFIG_STM32_IPCC
  FILES:=$(LINUX_DIR)/drivers/mailbox/stm32-ipcc.ko
  AUTOLOAD:=$(call AutoProbe,stm32-ipcc)
endef

$(eval $(call KernelPackage,stm32-ipcc))


define KernelPackage/stm32-mdf-adc
  TITLE:=STMicroelectronics STM32 MDF adc
  KCONFIG:=CONFIG_STM32_MDF_ADC
  FILES:=$(LINUX_DIR)/drivers/iio/adc/stm32-mdf-adc.ko
  $(call AddDepends/iio,@TARGET_stm32_stm32mp2 +kmod-stm32-mdf-core +kmod-industrialio-backend \
	  +kmod-industrialio-triggered-buffer +kmod-stm32-timer-trigger)
endef

$(eval $(call KernelPackage,stm32-mdf-adc))


define KernelPackage/stm32-mdf-core
  TITLE:=STMicroelectronics STM32 MDF core
  KCONFIG:=CONFIG_STM32_MDF_CORE
  FILES:=$(LINUX_DIR)/drivers/iio/adc/stm32-mdf-core.ko \
	 $(LINUX_DIR)/drivers/iio/adc/stm32-mdf-serial.ko
  AUTOLOAD:=$(call AutoProbe,stm32-mdf-core stm32-mdf-serial)
  $(call AddDepends/iio,@TARGET_stm32_stm32mp2)
endef

$(eval $(call KernelPackage,stm32-mdf-core))


define KernelPackage/stm32-omm
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 Octo Memory Manager
  DEPENDS:=+kmod-spi-stm32-ospi
  KCONFIG:=CONFIG_STM32_OMM
  FILES:=$(LINUX_DIR)/drivers/memory/stm32_omm.ko
  AUTOLOAD:=$(call AutoProbe,stm32-omm)
endef

$(eval $(call KernelPackage,stm32-omm))


define KernelPackage/stm32-rproc
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 remoteproc support
  DEPENDS:=@TARGET_stm32_stm32mp2
  KCONFIG:=CONFIG_STM32_RPROC
  FILES:=$(LINUX_DIR)/drivers/remoteproc/stm32_rproc.ko
  AUTOLOAD:=$(call AutoProbe,stm32_rproc)
endef

$(eval $(call KernelPackage,stm32-rproc))


define KernelPackage/stm32-m0-rproc
  SUBMENU:=$(OTHER_MENU)
  TITLE:=STM32 remoteproc support for CM0+
  DEPENDS:=@TARGET_stm32_stm32mp2
  KCONFIG:=CONFIG_STM32_M0_RPROC
  FILES:=$(LINUX_DIR)/drivers/remoteproc/stm32_m0_rproc.ko
  AUTOLOAD:=$(call AutoProbe,stm32_m0_rproc)
endef

$(eval $(call KernelPackage,stm32-m0-rproc))


define KernelPackage/stm32-timers
  TITLE:=STM32 Timers
  DEPENDS:=@TARGET_stm32 +kmod-mfd
  SUBMENU:=$(OTHER_MENU)
  KCONFIG:=CONFIG_MFD_STM32_TIMERS
  FILES:=$(LINUX_DIR)/drivers/mfd/stm32-timers.ko
  AUTOLOAD:=$(call AutoProbe,stm32-timers)
endef

$(eval $(call KernelPackage,stm32-timers))


define KernelPackage/stm32-timer-trigger
  TITLE:=STM32 Timer Trigger
  KCONFIG:=CONFIG_IIO_STM32_TIMER_TRIGGER
  FILES:=$(LINUX_DIR)/drivers/iio/trigger/stm32-timer-trigger.ko
  AUTOLOAD:=$(call AutoProbe,stm32-timer-trigger)
  $(call AddDepends/iio,@TARGET_stm32 +kmod-stm32-timers)
endef

$(eval $(call KernelPackage,stm32-timer-trigger))


define KernelPackage/stm32-thermal
  SUBMENU:=$(OTHER_MENU)
  TITLE:=Thermal framework support on STMicroelectronics STM32 series of SoCs
  KCONFIG:=CONFIG_STM32_THERMAL
  DEPENDS:=@TARGET_stm32_stm32mp1 +kmod-thermal
  FILES:=$(LINUX_DIR)/drivers/thermal/st/stm_thermal.ko
  AUTOLOAD:=$(call AutoProbe,stm_thermal)
endef

$(eval $(call KernelPackage,stm32-thermal))


define KernelPackage/st-thermal
  SUBMENU:=$(OTHER_MENU)
  TITLE:=Thermal sensors on STMicroelectronics STi series of SoCs
  KCONFIG:=CONFIG_ST_THERMAL \
	   CONFIG_ST_THERMAL_MEMMAP
  DEPENDS:=@TARGET_stm32 +kmod-thermal
  FILES:=$(LINUX_DIR)/drivers/thermal/st/st_thermal.ko \
	 $(LINUX_DIR)/drivers/thermal/st/st_thermal_memmap.ko
  AUTOLOAD:=$(call AutoProbe,st_thermal st_thermal_memmap)
endef

$(eval $(call KernelPackage,st-thermal))


define KernelPackage/tps6598x
  SUBMENU:=$(USB_MENU)
  TITLE:=TI TPS6598x USB Power Delivery controller driver
  KCONFIG:=CONFIG_TYPEC_TPS6598X \
	   CONFIG_POWER_SUPPLY=y
  DEPENDS:=+kmod-typec +kmod-usb-roles +kmod-regmap-i2c
  FILES:=$(LINUX_DIR)/drivers/usb/typec/tipd/tps6598x.ko
  AUTOLOAD:=$(call AutoProbe,tps6598x)
endef

$(eval $(call KernelPackage,tps6598x))


define KernelPackage/typec
  SUBMENU:=$(USB_MENU)
  TITLE:=USB Type-C Support
  DEPENDS:=@USB_SUPPORT
  KCONFIG:=CONFIG_TYPEC \
	   CONFIG_TYPEC_ANX7411=n \
	   CONFIG_TYPEC_TPS6598X=n \
	   CONFIG_TYPEC_RT1719=n \
	   CONFIG_TYPEC_HD3SS3220=n \
	   CONFIG_TYPEC_STUSB160X=n \
	   CONFIG_TYPEC_WUSB3801=n \
	   CONFIG_TYPEC_MUX_FSA4480=n \
	   CONFIG_TYPEC_MUX_PI3USB30532=n \
	   CONFIG_TYPEC_MUX_NB7VPQ904M=n \
	   CONFIG_QCOM_PMIC_GLINK=n
  FILES:=$(LINUX_DIR)/drivers/usb/typec/typec.ko
  AUTOLOAD:=$(call AutoProbe,typec)
endef

$(eval $(call KernelPackage,typec))


define KernelPackage/typec-mux-gpio-sbu
  SUBMENU:=$(USB_MENU)
  TITLE:=Generic GPIO based SBU mux for USB Type-C applications
  DEPENDS:=@USB_SUPPORT +kmod-typec
  KCONFIG:=CONFIG_TYPEC_MUX_GPIO_SBU
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/gpio-sbu-mux.ko
  AUTOLOAD:=$(call AutoProbe,gpio-sbu-mux)
endef

$(eval $(call KernelPackage,typec-mux-gpio-sbu))


define KernelPackage/typec-st-tcpp
  SUBMENU:=$(USB_MENU)
  TITLE:=STMicroelectronics TCCP USB-C Protection for UCPD DRP
  DEPENDS:=@USB_SUPPORT +kmod-typec-tcpm +kmod-i2c-core
  KCONFIG:=CONFIG_TYPEC_ST_TCPP
  FILES:=$(LINUX_DIR)/drivers/usb/typec/tcpm/st_tcpp.ko
  AUTOLOAD:=$(call AutoProbe,st_tcpp)
endef

$(eval $(call KernelPackage,typec-st-tcpp))


define KernelPackage/typec-tcpm
  SUBMENU:=$(USB_MENU)
  TITLE:=USB Type-C Port Controller Manager
  DEPENDS:=@USB_SUPPORT +kmod-usb-common +kmod-typec +kmod-usb-roles
  KCONFIG:=CONFIG_TYPEC_TCPM \
	   CONFIG_TYPEC_TCPCI=n \
	   CONFIG_TYPEC_FUSB302=n
  FILES:=$(LINUX_DIR)/drivers/usb/typec/tcpm/tcpm.ko
  AUTOLOAD:=$(call AutoProbe,tcpm)
endef

$(eval $(call KernelPackage,typec-tcpm))


define KernelPackage/typec-ucpd-stm32
  SUBMENU:=$(USB_MENU)
  TITLE:=USB-C UCPD Interface for STM32
  DEPENDS:=@USB_SUPPORT +kmod-typec-tcpm +kmod-typec-st-tcpp
  KCONFIG:=CONFIG_TYPEC_UCPD_STM32
  FILES:=$(LINUX_DIR)/drivers/usb/typec/tcpm/stm32_ucpd.ko
  AUTOLOAD:=$(call AutoProbe,stm32_ucpd)
endef

$(eval $(call KernelPackage,typec-ucpd-stm32))


define KernelPackage/typec-ucsi
  SUBMENU:=$(USB_MENU)
  TITLE:=USB Type-C Connector System Software Interface driver
  DEPENDS:=@USB_SUPPORT +kmod-usb-common +kmod-typec +kmod-usb-roles
  KCONFIG:=CONFIG_TYPEC_UCSI \
	   CONFIG_UCSI_CCG=n \
	   CONFIG_UCSI_PMIC_GLINK=n
  FILES:=$(LINUX_DIR)/drivers/usb/typec/ucsi/typec_ucsi.ko
  AUTOLOAD:=$(call AutoProbe,typec_ucsi)
endef

$(eval $(call KernelPackage,typec-ucsi))


define KernelPackage/typec-mux-it5205
  SUBMENU:=$(USB_MENU)
  TITLE:=ITE IT5205 Type-C USB Alt Mode Passive MUX driver
  DEPENDS:=@USB_SUPPORT +kmod-typec +kmod-i2c-core
  KCONFIG:=CONFIG_TYPEC_MUX_IT5205
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/it5205.ko
  AUTOLOAD:=$(call AutoProbe,it5205)
endef

$(eval $(call KernelPackage,typec-mux-it5205))


define KernelPackage/typec-mux-ps883x
  SUBMENU:=$(USB_MENU)
  TITLE:=Parade PS883x Type-C retimer driver
  # @!PACKAGE_kmod-drm because TYPEC_MUX_PS883X depends on DRM || DRM=n
  DEPENDS:=@USB_SUPPORT \
	   +kmod-typec \
	   +kmod-i2c-core \
	   @(!PACKAGE_kmod-drm=m&&!PACKAGE_kmod-drm)
  KCONFIG:=CONFIG_TYPEC_MUX_PS883X
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/ps883x.ko
  AUTOLOAD:=$(call AutoProbe,ps883x)
endef

$(eval $(call KernelPackage,typec-mux-ps883x))


define KernelPackage/typec-mux-ptn36502
  SUBMENU:=$(USB_MENU)
  TITLE:=NXP PTN36502 Type-C redriver driver
  # @!PACKAGE_kmod-drm because TYPEC_MUX_PTN36502 depends on DRM || DRM=n
  DEPENDS:=@USB_SUPPORT \
	   +kmod-typec \
	   +kmod-i2c-core \
	   @(!PACKAGE_kmod-drm=m&&!PACKAGE_kmod-drm)
  KCONFIG:=CONFIG_TYPEC_MUX_PTN36502
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/ptn36502.ko
  AUTOLOAD:=$(call AutoProbe,ptn36502)
endef

$(eval $(call KernelPackage,typec-mux-ptn36502))


define KernelPackage/typec-mux-tusb1046
  SUBMENU:=$(USB_MENU)
  TITLE:=TI TUSB1046 Type-C crosspoint switch driver
  DEPENDS:=@USB_SUPPORT +kmod-typec +kmod-i2c-core
  KCONFIG:=CONFIG_TYPEC_MUX_TUSB1046
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/tusb1046.ko
  AUTOLOAD:=$(call AutoProbe,tusb1046)
endef

$(eval $(call KernelPackage,typec-mux-tusb1046))


define KernelPackage/typec-tbt-altmode
  SUBMENU:=$(USB_MENU)
  TITLE:=Thunderbolt3 Alternate Mode driver
  DEPENDS:=@USB_SUPPORT +kmod-typec
  KCONFIG:=CONFIG_TYPEC_TBT_ALTMODE
  FILES:=$(LINUX_DIR)/drivers/usb/typec/altmodes/typec_thunderbolt.ko
  AUTOLOAD:=$(call AutoProbe,typec_thunderbolt)
endef

$(eval $(call KernelPackage,typec-tbt-altmode))


define KernelPackage/typec-mux-wcd939x-usbss
  SUBMENU:=$(USB_MENU)
  TITLE:=Qualcomm WCD939x USBSS Analog Audio Switch driver
  DEPENDS:=@USB_SUPPORT +kmod-typec +kmod-i2c-core
  KCONFIG:=CONFIG_TYPEC_MUX_WCD939X_USBSS
  FILES:=$(LINUX_DIR)/drivers/usb/typec/mux/wcd939x-usbss.ko
  AUTOLOAD:=$(call AutoProbe,wcd939x-usbss)
endef

$(eval $(call KernelPackage,typec-mux-wcd939x-usbss))


define KernelPackage/usb-dwc3-stm32
  TITLE:=STM32 DWC3 support
  KCONFIG:=CONFIG_USB_DWC3_STM32
  FILES:=$(LINUX_DIR)/drivers/usb/dwc3/dwc3-stm32.ko
  AUTOLOAD:=$(call AutoProbe,dwc3-stm32)
  $(call AddDepends/usb,@TARGET_stm32 +kmod-usb-dwc3)
endef

$(eval $(call KernelPackage,usb-dwc3-stm32))


define KernelPackage/usb-stm32-usbh
  TITLE:=STM32 USB2 Host Glue support
  KCONFIG = CONFIG_USB_STM32_USBH
  FILES:= \
	$(LINUX_DIR)/drivers/usb/host/usbh-stm32.ko
  AUTOLOAD:=$(call AutoLoad,45,usbh_stm32,1)
  $(call AddDepends/usb,@TARGET_stm32_stm32mp2)
endef

define KernelPackage/usb-stm32-usbh/description
  Enables support for USB2 Host controller on STM32MP25, configures
  glue logic around EHCI and OHCI host controller handled via
  ehci-platform.o and ohci-platform.o.
endef

$(eval $(call KernelPackage,usb-stm32-usbh))


define KernelPackage/ucsi-stm32g0
  SUBMENU:=$(USB_MENU)
  TITLE:=UCSI Interface Driver for STM32G0
  DEPENDS:=@USB_SUPPORT +kmod-typec-ucsi +kmod-i2c-core
  KCONFIG:=CONFIG_UCSI_STM32G0
  FILES:=$(LINUX_DIR)/drivers/usb/typec/ucsi/ucsi_stm32g0.ko
  AUTOLOAD:=$(call AutoProbe,ucsi-stm32g0)
endef

$(eval $(call KernelPackage,ucsi-stm32g0))


define KernelPackage/virtio-rpmsg-bus
  SUBMENU:=$(OTHER_MENU)
  TITLE:=Virtio RPMSG bus driver
  DEPENDS:=@TARGET_stm32_stm32mp2 +kmod-rpmsg +kmod-rpmsg-ns
  KCONFIG:=CONFIG_RPMSG_VIRTIO
  FILES:=$(LINUX_DIR)/drivers/rpmsg/virtio_rpmsg_bus.ko
  AUTOLOAD:=$(call AutoProbe,virtio_rpmsg_bus)
endef

$(eval $(call KernelPackage,virtio-rpmsg-bus))
