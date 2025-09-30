# AnyKernel3 Ramdisk Mod Script
# osm0sis @ xda-developers

## AnyKernel setup
# begin properties
properties() { '
kernel.string=XOOTIES.5.0 For Xiaomi MI9 MIUI KernelSU-Next v1.1.1(12851) SUSFS v1.5.5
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

ui_print "-> Installing Module XOOTIES.5.0";
XOOTIESKSUN=/data/adb/modules/XOOTIES.5.0
# Place XOOTIESKSUN options
rm -rf $XOOTIESKSUN
mkdir -p $XOOTIESKSUN
cp -Rf /tmp/anykernel/common/* $XOOTIESKSUN
chmod 755 $XOOTIESKSUN/service.sh
chmod 755 $XOOTIESKSUN/post-fs-data.sh

flash_boot;
## end install
