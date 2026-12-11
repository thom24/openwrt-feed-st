# STMicroelectronics feed for OpenWRT

This repository is an OpenWRT feed dedicated to supporting the
[STMicroelectronics](https://www.st.com)
[STM32MP1](https://www.st.com/en/microcontrollers-microprocessors/stm32mp1-series.html)
and
[STM32MP2](https://www.st.com/en/microcontrollers-microprocessors/stm32mp2-series.html)
platforms.

Using this project is not strictly necessary as OpenWrt itself has support for
stm32 target.
But this feed integrates the [STMicroelectronics](https://www.st.com) BSP,
whereas OpenWrt uses upstream components.
And more boards are supported in the feed.

You are using the `master` branch of the feed, which is based on the OpenWrt
branch `master`.
Actually the feed is based on OpenWrt
master `r38668-83fbea0d3a` (commit [83fbea0d3a](https://github.com/openwrt/openwrt/commit/83fbea0d3a05d2d5eed840e4a34a8e543e7a0e2e)).

## Supported devices

1. `STM32MP157F-DK2`: minimal support for the [STM32MP157F Discovery Kit 2](https://www.st.com/en/evaluation-tools/stm32mp157f-dk2.html)
   board.

2. `STM32MP157F-DK2-DEMO`: based on the `STM32MP157F-DK2` device including
   additional packages like a web interface to configure the device.

3. `STM32MP135F-DK`: minimal support for the [STM32MP135F Discovery Kit](https://www.st.com/en/evaluation-tools/stm32mp135f-dk.html)
   board.

4. `STM32MP135F-DK-DEMO`: based on the `STM32MP135F-DK` device including
   additional packages like a web interface to configure the device.

5. `STM32MP257F-EV1`: minimal support for the [STM32MP257F Evaluation](https://www.st.com/en/evaluation-tools/stm32mp257f-ev1.html)
   board.

6. `STM32MP257F-EV1-DEMO`: based on the `STM32MP257F-EV1` device including
   additional packages like a web interface to configure the device.

7. `STM32MP257F-DK`: minimal support for the [STM32MP257F Discovery Kit](https://www.st.com/en/evaluation-tools/stm32mp257f-dk.html)
   board.

8. `STM32MP257F-DK-DEMO`: based on the `STM32MP257F-DK` device including
   additional packages like a web interface to configure the device.

9. `STM32MP235F-DK`: minimal support for the [STM32MP235F Discovery Kit](https://www.st.com/en/microcontrollers-microprocessors/stm32mp235f.html)
   board. Although this board does not physically exist, it enables users to
   emulate the behavior of an `STM32MP235` system using the `STM32MP257F Discovery Kit`.
   Since the STM32MP235 implements a subset of the STM32MP257 features, this
   configuration allows developers to evaluate the STM32MP235 SoC.

10. `STM32MP235F-DK-DEMO`: based on the `STM32MP235F-DK` device including
    additional packages like a web interface to configure the device.

11. `STM32MP215F-DK`: minimal support for the [STM32MP215F Discovery Kit](https://wiki.st.com/stm32mpu/wiki/STM32MP215x-DKx_-_hardware_description)
    board.

12. `STM32MP215F-DK-DEMO`: based on the `STM32MP215F-DK` device including
    additional packages like a web interface to configure the device.


|Supported features|STM32MP157F-DK2|STM32MP135F-DK|STM32MP257F-EV1|STM32MP257F-DK|STM32MP235F-DK|STM32MP215F-DK|
|------------------|---------------|--------------|---------------|--------------|--------------|--------------|
|Sysupgrade|yes|yes|yes|yes|yes|yes|
|Ethernet|yes|yes|yes|yes|yes|yes|
|Watchdog|yes|yes|yes|yes|yes|yes|
|RTC|yes|yes|yes|yes|yes|yes|
|Hardware RNG (Optee)|yes|yes|yes|yes|yes|yes|
|LED|yes|yes|yes|yes|yes|yes|
|Button|yes (USER1)|no|yes (USER1/USER2)|yes (USER1/USER2)|yes|yes (USER1/USER2)|
|Wifi|yes|yes|x|yes|yes|x|
|USB Type-A|yes|yes|yes|yes|yes|x|
|Remote processors|no|no|yes (demo profile)|yes (demo profile)|yes (demo profile)|yes (demo profile)|
|USB Type-C|no|no|yes dual-role (demo profile)|yes dual-role (demo profile)|yes dual-role (demo profile)|yes dual-role (demo profile)|
|PCIe|x|x|yes root complex (demo profile)|x|x|x|

## BSP

This feed is based on the `STPM32MP1/STM32MP2 BSP v7`.

|Components|Version|
|----------|-------|
|TF-A|v2.14-stm32mp-r1|
|U-Boot|2026.04-stm32mp-r1|
|OPTEE|4.8.0-stm32mp-r1|
|Linux|OpenWRT kernel v6.18.64 + v6.18-stm32mp-r1|

For the kernel, the patches from the v6.18-stm32mp branch until the tag
v6.18-stm32mp-r1 were added.
They are available in `target/linux/stm32/patches-6.18/`.

Some patches were removed as they were applied in Linux, or they are already
applied by OpenWrt:
- 950-0015: ee0973264849 ("sched/fair: Revert 6d71a9c61604 ("sched/fair: Fix EEVDF entity placement bug causing scheduling lag")")
- 950-0336: 24084cbb7ac1 ("mmc: core: sdio: fix S18A broken devices")
- 950-0429: 43514da97f41 ("net: page_pool: Remove zone/policy GFP flags when allocating XArray entries")
- 950-0641: 045b9786f279 ("spi: stm32: correct error handling for sram_rx_buf")
- 950-0643: 4c916a3784cf ("spi: stm32: only allocate gen_pool buffer if needed")
- 950-0852: b7e1484e42fc ("media: stm32: csi: correct remote pad retrieval")
- 950-1280: ada4482c6330 ("usb: typec: ucsi: fix connector workqueue flush in ucsi_unregister")

Some patches had to be modified to fix some conflicts:
- 950-0050: 65530b7c2be8 ("firmware: arm_scmi: defer RX handling to a kthread work item")
- 950-0056: 9b41938b02b8 ("tee: optee: add irq chip")
- 950-0059: d151c29a9054 ("tee: optee: PM_NOIRQ support for OP-TEE invocation")
- 950-0262: ed1f701647db ("irqchip: stm32mp-exti: Set the GPIO interrupt mux")
- 950-0383: 0461ce0fe4b6 ("net: stmmac: add properties to manage Tx/Rx QoS")
- 950-0426: 653edc43ea5c ("net: phy: realtek: convert RTL8211F to .disable_autonomous_eee")
- 950-0430: 64e428f8e563 ("net: stmmac: rebuild RX descriptors before restarting DMA on resume")
- 950-0531: c38f8ddea4f2 ("hwspinlock: qcom: use new callback to initialize hwspinlock priv")
- 950-0724: 03c3ac287447 ("hwrng: stm32 - add RNG support for STM32MP21")
- 950-0978: 19dea5d542b8 ("iio: adc: stm32-adc: manage characterization voltage diversity")
- 950-0979: 8f31cc02c1c3 ("iio: adc: stm32: add support for stm32mp25")
- 950-1244: 58fe23b5e947 ("usb: dwc2: Add battery charging detection support for stm32mp21")
- 950-1310: e0cbb7ea84e3 ("arm64: dts: st: switch typec to dual role on stm32mp257f-ev1")

## Starter Package

If you want to use OpenWrt on STM32MPU platforms without building everything
yourself from source, we provide a Starter Package which contains:

* The prebuilt factory and sysupgrade images for all profiles. Refer to the [flash
  and boot section](#Flashing-and-booting-the-system) to learn how to
  use the pre-built images.

* A Software Development Kit (SDK) that allows you to build and package
  applications for the target.

* An Image Builder that allows you to create custom images without the need
  for compiling them from source. It downloads pre-compiled packages and
  integrates them in a single flashable image.

* A build info file that contains the configuration used to build the Starter
  Package.

* A feed info file that contains the feed configuration used to build the Starter
  Package.

* A Software Bill of Materials (SBOM).

* A target repository (contains kmods and target-specific packages) that allows
  to install additional packages on the device.

* A ST repository that contains packages (non target-specific) from ST feed.

The following table provides links to all these artifacts, compiled with the
latest `openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06` release.

| Starter Package | stm32mp1 | stm32mp2 |
|-----------------|----------|----------|
| Factory images | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1-factory-images.tar.gz) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2-factory-images.tar.gz) |
| Sysupgrade images | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1-sysupgrade-images.tar.gz) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2-sysupgrade-images.tar.gz) |
| USB images | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1-usb-images.tar.gz) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2-usb-images.tar.gz) |
| SDK | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-sdk-stm32-stm32mp1.Linux-x86_64.tar.zst) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-sdk-stm32-stm32mp2.Linux-x86_64.tar.zst) |
| Image Buider | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-imagebuilder-stm32-stm32mp1.Linux-x86_64.tar.zst) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-imagebuilder-stm32-stm32mp2.Linux-x86_64.tar.zst) |
| Build info | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/config-stm32-stm32mp1.buildinfo) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/config-stm32-stm32mp2.buildinfo) |
| Feed info | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/feeds-stm32-stm32mp1.buildinfo) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/feeds-stm32-stm32mp2.buildinfo) |
| SBOM | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1.bom.cdx.json) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2.bom.cdx.json) |
| target repository | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1-target-repository.tar.gz) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2-target-repository.tar.gz) |
| ST repository | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp1-st-repository.tar.gz) | [URL](https://bootlin.com/pub/openwrt-st/openstlinux-6.18-openwrt-master-r38668-83fbea0d3a-mpu-v26.11.06/openwrt-stm32-stm32mp2-st-repository.tar.gz) |

## Getting started

### Pre-requisites

In order to use [OpenWRT](https://openwrt.org/), you need to have a Linux or
Unix like distribution installed on your workstation.
And you need to install a set of packages as described in the
[OpenWRT Build system setup](https://openwrt.org/docs/guide-developer/toolchain/install-buildsystem).

### Getting the code

The feed is designed to work with the `master` branch of OpenWRT (last
tested commit is [d6a91d867b](https://github.com/openwrt/openwrt/commit/d6a91d867bb24c4fc99200743d186b39fde246ac).

```bash
$ git clone https://git.openwrt.org/openwrt/openwrt.git
$ cd openwrt
$ git checkout d6a91d867b
```

Next step is to add the [STMicroelectronics](https://www.st.com) feed in the
`feeds.conf.default` file.

```bash
$ cat feeds.conf.default
src-git st https://github.com/bootlin/openwrt-feed-st.git
src-git packages https://git.openwrt.org/feed/packages.git
src-git luci https://git.openwrt.org/project/luci.git
src-git routing https://git.openwrt.org/feed/routing.git
src-git telephony https://git.openwrt.org/feed/telephony.git
#src-git video https://github.com/openwrt/video.git
#src-git targets https://github.com/openwrt/targets.git
#src-git oldpackages http://git.openwrt.org/packages.git
#src-link custom /usr/src/openwrt/custom-feed
```

Then fetch the code of all feeds

```bash
$ ./scripts/feeds update -a
```

### Install the feeds

Install stm32 target

```bash
$ ./scripts/feeds install -f stm32
```

Install all other packages

```bash
$ ./scripts/feeds install -p st -a -f
$ ./scripts/feeds install -a -f
```
(Some overriding warnings can occur, if you used `-f` please ignore them).

### Configure and build

Run `make menuconfig`

```bash
$ make menuconfig
```

Then select `STMicroelectronics STM32` for the `Target System`, `STM32MP1` or
`STM32MP2` for the `Subtarget`, and select the `Target Profile` corresponding to
your hardware (for example `STMicroelectronics STM32MP135F-DK`).

Then to start the build.

```bash
$ make -j$(nproc)
```

## Flashing and booting the system

All images generated for are stored in `bin/targets/stm32/stm32mp1/` for
subtarget `stm32mp1` and in `bin/targets/stm32/stm32mp2/` for subtarget
`stm32mp2`.
The images to flash on the SDCard are
`openwrt-stm32-stm32mpX-stm32mpXXXXX-ext4-factory.img.gz`.

```bash
$ gzip -d -c bin/targets/stm32/stm32mp1/openwrt-stm32-stm32mp1-stm32mp135f-dk-ext4-factory.img.gz | dd of=/dev/sdX
```
(Note: this assumes your SD card appears as `/dev/sdX` on your system.)

Then:

1. Insert the microSD card
   - STM32MP157: connector CN15
   - STM32MP135: connector CN3
   - STM32MP257-EV1: connector CN1
   - STM32MP257-DK and STM32MP235-DK: connector CN6
   - STM32MP215-DK: connector CN7

2. Plug a micro-USB cable or USB-C for `STM32MP257` and run your serial
   communication program on /dev/ttyACM0
   - STM32MP157: connector CN11
   - STM32MP135: connector CN10

3. Configure the SW1 switch to boot on SD card
   - STM32MP157: BOOT0 and BOOT2 to ON
   - STM32MP135: BOOT0 to ON, BOOT1 to OFF, BOOT2 to ON
   - STM32MP257: BOOT0 to ON, BOOT1 and BOOT2 and BOOT3 to OFF

4. Plug a USB-C cable or Barrel cable for `STM32MP257` to power-up the board.
   - STM32MP157: connector CN6
   - STM32MP135: connector CN12
   - STM32MP257: connector CN20

5. The system will start, with the console on UART. The default user is root
   with no password. The login is automatic.

Note that `STM32MP257` can be powered using the USB-C (CN21) if the jumper JP4
is set to the positioin [2-3].

```
BusyBox v1.36.1 (2024-02-14 15:44:53 UTC) built-in shell (ash)

  _______                     ________        __
 |       |.-----.-----.-----.|  |  |  |.----.|  |_
 |   -   ||  _  |  -__|     ||  |  |  ||   _||   _|
 |_______||   __|_____|__|__||________||__|  |____|
          |__| W I R E L E S S   F R E E D O M
 -----------------------------------------------------
 OpenWrt SNAPSHOT, r24943+13-3a073a0212
 -----------------------------------------------------
=== WARNING! =====================================
There is no root password defined on this device!
Use the "passwd" command to set up a new password
in order to prevent unauthorized SSH logins.
--------------------------------------------------
root@OpenWrt:/#
```

## Additional informations

This chapter contains some informations which are specific to the stm32 target.
For the generic informations, please refer to the [Official OpenWRT
documentation](https://openwrt.org/docs/guide-user/start).

### Ethernet

The configuration of Ethernet interfaces is the default OpenWRT configuration:

- `STM32MP157F-DK2`: `lan` interface
- `STM32MP135F-DK`: `lan` interface (`ETH1`) and `wan` interface (`ETH2`)
- `STM32MP257-EV1`: `lan` interface (`ETH1`) and `wan` interface (`ETH2`)
- `STM32MP257F-DK`: `lan` interface

The `lan` interface is configured with a static ip address 192.168.1.1 and a
dhcp server is running.  
The `wan` interface is in dhcp mode.  
By default the management protocols are only accessible from the lan interface.

### System upgrade

For a system upgrade, an upgrade image shall be used (image labelled
...-sysupgrade.img.gz).

The demo and non-demo profiles are compatible, it means you can update a
`STM32MP135F-DK` profile with a `STM32MP135F-DK-DEMO` image (vice versa) for
example.

By default, the sysupgrade mechanism updates the partitions one by one. If the
partition table is different (for example the rootfs partition is 10MiB bigger),
the full image is written.

The U-Boot environment variables are always preserved during an upgrade.  
To erase the environment variables, flash the factory image on the SDCard or
use the `env erase` command from U-Boot.

Useful link: [Upgrading OpenWrt firmware using LuCI and CLI](https://openwrt.org/docs/guide-user/installation/generic.sysupgrade)

### Button

The kernel module `gpio-button-hotplug` is used to support buttons.  

To easily test the button:

```
mkdir -p /etc/hotplug.d/button

cat << "EOF" > /etc/hotplug.d/button/buttons
logger "the button was ${BUTTON} and the action was ${ACTION}"
EOF

root@OpenWrt:/# logread -f
Fri Mar 15 14:28:09 2024 user.notice root: the button was BTN_1 and the action was pressed
Fri Mar 15 14:28:09 2024 user.notice root: the button was BTN_1 and the action was released
```
Useful link: [Attach functions to a push button](https://openwrt.org/docs/guide-user/hardware/hardware.button)

### LED

One LED is defined and labelled `blue:heartbeat` (`LD8` for `STM32MP157F-DK2`,
`LD3` for `STM32MP135F-DK` and `LED1` for `STM32MP257F-EV1`). By default it is
configured to use the heartbeat trigger.

Useful link: [LED Configuration](https://openwrt.org/docs/guide-user/base-system/led_configuration)

### USB

Only mass storage are supported on the USB Type-A by default.

### Hardware RNG

By default OpenWrt uses urngd, a micro non-physical true random number generator based on timing jitter.
To use Hardware RNG as entropy source,
[rng-tools](https://github.com/openwrt/packages/tree/master/utils/rng-tools) package shall be used.

```
uci set system.@rngd[0].enabled="1"
uci set system.@rngd[0].device="/dev/hwrng"
uci commit system
service urngd disable && service urngd stop
service rngd restart
```

## Going further

* [Using the STM32 Cube Programmer](docs/stm32cubeprogrammer.md)
* [Using the Remote Processors](docs/remoteproc.md)
* [Using the USB Type-C](docs/usbc.md)
* [Using the OpenWrt SDK](docs/sdk.md)
* [Using the OpenWrt Image Builder](docs/imagebuilder.md)
* [Using the package repositories](docs/repositories.md)
* [Benchmarking](docs/benchmarking.md)
* [Release notes](docs/release-notes.md)
