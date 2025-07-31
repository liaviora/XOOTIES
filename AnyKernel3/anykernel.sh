# AnyKernel3 Ramdisk Mod Script
# osm0sis @ xda-developers

## AnyKernel setup
# begin properties
properties() { '
kernel.string=CANBERRY.7.0-VV3 For Xiaomi MI9 MIUI KernelSU-Next v1.0.9(12797) SUSFS v1.5.5
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=cepheus
device.name2=
device.name3=
device.name4=
device.name5=
supported.versions=10
supported.patchlevels=
'; } # end properties

# shell variables
block=auto;
is_slot_device=auto;
ramdisk_compression=auto;


## AnyKernel methods (DO NOT CHANGE)
# import patching functions/variables - see for reference
. tools/ak3-core.sh;


## AnyKernel install
split_boot;

mv $home/rd-new.cpio $home/ramdisk-new.cpio

ui_print "-> Installing CANBERRY.7.0-VV3 Magisk Module";
CANBERRY7Magisk=/data/adb/modules/CANBERRY.7.0-VV3
# Place CANBERRY.7.0-VV3 options
rm -rf $CANBERRY7Magisk
mkdir -p $CANBERRY7Magisk
cp -Rf /tmp/anykernel/common/* $CANBERRY7Magisk
chmod 755 $CANBERRY7Magisk/service.sh
chmod 755 $CANBERRY7Magisk/post-fs-data.sh

flash_boot;
## end install
