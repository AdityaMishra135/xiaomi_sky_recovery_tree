#
# AERA Recovery R1.0 build variables for Xiaomi sky (Redmi 12 5G / POCO M6 Pro 5G / Redmi Note 12R)
#

FDEVICE="sky"

aera_get_target_device() {
	local script_path
	script_path="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
	if echo "$script_path" | grep -q "/$FDEVICE$"; then
		AERA_BUILD_DEVICE="$FDEVICE"
	elif echo "$0" | grep -q "$FDEVICE"; then
		AERA_BUILD_DEVICE="$FDEVICE"
	fi
}

if [ -z "$AERA_BUILD_DEVICE" ]; then
	aera_get_target_device
fi

if [ "$1" = "$FDEVICE" ] || [ "$AERA_BUILD_DEVICE" = "$FDEVICE" ]; then
	export LC_ALL="C"
	export ALLOW_MISSING_DEPENDENCIES=true
	export AERA_AB_DEVICE=1
	export AERA_VIRTUAL_AB_DEVICE=1
	export AERA_VANILLA_BUILD=1
	export AERA_PRODUCT_PREFIX=AERA
	export AERA_BUILD_STATUS="${AERA_BUILD_STATUS:-Unofficial}"
	export AERA_BUILD_TYPE="${AERA_BUILD_TYPE:-Beta}"
	export AERA_MAINTAINER="IRONHIDE"
	export AERA_DEFAULT_KEYMASTER_VERSION="4.1"
	export AERA_DEFAULT_TIMEZONE="IST-5:30"
	export AERA_DEVICE_WITHOUT_PERSIST=1
	export AERA_DISABLE_MIUI_SPECIFIC_FEATURES=1
	export AERA_NO_TREBLE_COMPATIBILITY_CHECK=1
	export AERA_FLASHLIGHT_ENABLE=1
	export AERA_FL_PATH1="/tmp/flashlight"
	export AERA_USE_GREEN_LED=0
	export AERA_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
	export AERA_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"

	# Extras
	export AERA_USE_BASH_SHELL=1
	export AERA_USE_TAR_BINARY=1
	export AERA_USE_SED_BINARY=1
	export AERA_USE_XZ_UTILS=1
	export AERA_USE_ZSTD_BINARY=1
	export AERA_USE_LZ4_BINARY=1
	export AERA_USE_DATE_BINARY=1
	export AERA_USE_GREP_BINARY=1
	export AERA_USE_BUSYBOX_BINARY=1
	export AERA_USE_NANO_EDITOR=1
	export AERA_ASH_IS_BASH=1
	export AERA_DELETE_AROMAFM=1
	export AERA_DELETE_MAGISK_ADDON=1
	export AERA_USE_UPDATED_MAGISKBOOT=1
	export AERA_USE_FSCK_EROFS_BINARY=1
	export AERA_USE_PATCHELF_BINARY=1
	export AERA_REPORT_HARMLESS_MOUNT_ISSUES=1
	export AERA_IGNORE_LOGICAL_MOUNT_ERRORS=1
	export AERA_LOOP_DEVICE_ERRORS_TO_LOG=1
	export AERA_INSTALLER_DEBUG_MODE=0
	export AERA_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO=1
	export AERA_SETTINGS_ROOT_DIRECTORY=/data/recovery
	export AERA_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard
	export AERA_ALLOW_EARLY_SETTINGS_LOAD=1
	export AERA_DONT_PATCH_ENCRYPTED_DEVICE=1
	export AERA_USE_LZ4_COMPRESSION=1

	# Root Manager (KernelSU / KernelSU Next / SukiSU)
	export AERA_ENABLE_ROOT_MANAGER=1

	export TARGET_DEVICE_ALT="sky,skyin"
	export AERA_TARGET_DEVICES="$TARGET_DEVICE_ALT"

	# AERA begins at R1.0; do not append legacy variant or patch suffixes.
	unset AERA_VARIANT
	unset AERA_MAINTAINER_PATCH_VERSION
fi