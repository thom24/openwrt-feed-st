#!/bin/sh
# Copyright (C) 2024 Bootlin

set -ex

if [ "${EMMC}" = "1" ]; then
	ARGUMENTS=7
        HELP="SYNTAX: $0 <file> <fip> <bootfs image> <rootfs image> <env size> <bootfs size> <rootfs size>"
else
	ARGUMENTS=8
        HELP="SYNTAX: $0 <file> <fsbl> <fip> <bootfs image> <rootfs image> <env size> <bootfs size> <rootfs size>"
fi

[ "$#" = "${ARGUMENTS}" ] || {
	echo "${HELP}"
	exit 1
}

OUTPUT="${1}"
shift
[ "${EMMC}" != "1" ] && {
	FSBL="${1}"
	shift
}
FIP="${1}"
shift
BOOTFS="${1}"
shift
ROOTFS="${1}"
shift
ENVSIZE="$((${1} / 1024))"
shift
BOOTFSSIZE="${1}"
shift
ROOTFSSIZE="${1}"

if [ "${EMMC}" = "1" ]; then
	set $(ptgen -o "${OUTPUT}" -g -a 3 -l 2048 -G ${GUID} -N fip -p 4M -N u-boot-env -p "${ENVSIZE}" -N boot -p${BOOTFSSIZE}M -N rootfs -p ${ROOTFSSIZE}M)
	FIPOFFSET="$((${1} / 512))"
	FIPSIZE="$((${2} / 512))"
	ENVOFFSET="$((${3} / 512))"
	ENVSIZE="$((${4} / 512))"
	BOOTFSOFFSET="$((${5} / 512))"
	BOOTFSSIZE="$((${6} / 512))"
	ROOTFSOFFSET="$((${7} / 512))"
	ROOTFSSIZE="$((${8} / 512))"
else
	set $(ptgen -o "${OUTPUT}" -g -a 4 -l 2048 -G ${GUID} -N fsbla -p 512k -N fip -p 4M -N u-boot-env -p "${ENVSIZE}" -N boot -p${BOOTFSSIZE}M -N rootfs -p ${ROOTFSSIZE}M)
	FSBLAOFFSET="$((${1} / 512))"
	FSBLASIZE="$((${2} / 512))"
	FIPOFFSET="$((${3} / 512))"
	FIPSIZE="$((${4} / 512))"
	ENVOFFSET="$((${5} / 512))"
	ENVSIZE="$((${6} / 512))"
	BOOTFSOFFSET="$((${7} / 512))"
	BOOTFSSIZE="$((${8} / 512))"
	ROOTFSOFFSET="$((${9} / 512))"
	ROOTFSSIZE="$((${10} / 512))"
fi

[ "${EMMC}" = "1" ] || dd bs=512 if="${FSBL}" of="${OUTPUT}" seek="${FSBLAOFFSET}" conv=notrunc
dd bs=512 if="${FIP}"  of="${OUTPUT}" seek="${FIPOFFSET}" conv=notrunc
dd bs=512 if=/dev/zero of="${OUTPUT}" seek="${ENVOFFSET}" count="${ENVSIZE}" conv=notrunc
dd bs=512 if="${BOOTFS}" of="${OUTPUT}" seek="${BOOTFSOFFSET}" conv=notrunc
dd bs=512 if="${ROOTFS}" of="${OUTPUT}" seek="${ROOTFSOFFSET}" conv=notrunc
