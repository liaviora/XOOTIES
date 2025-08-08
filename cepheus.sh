#!/bin/bash

# Resources
THREAD=-j2
DEFCONFIG=cepheus_defconfig
ANYKERNEL3_DIR=$PWD/AnyKernel3/
FINAL_KERNEL_ZIP=CANBERRY.7.0-VV4-KSUN-V1.0.9.zip

# Kernel Details
VER=.7.0-VV4
BASE_AK_VER=CANBERRY
AK_VER=$BASE_AK_VER$VER
export LOCALVERSION=-$AK_VER
export KBUILD_BUILD_USER=Lovietanindi
export KBUILD_BUILD_HOST=Runa


export CLANG_PATH=${HOME}/toolchain/Clang-11/bin/
export PATH=${CLANG_PATH}:${PATH}
export CLANG_TRIPLE=aarch64-linux-gnu-
export CROSS_COMPILE=${HOME}/toolchain/aarch64-linux-android-4.9/bin/aarch64-linux-android-
export CROSS_COMPILE_ARM32=${HOME}/toolchain/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
export ARCH=arm64
export SUBARCH=arm64
export CXXFLAGS="$CXXFLAGS -fPIC"
export DTC_EXT=${HOME}/toolchain/dtc/dtc-1.4.4/prebuilt/dtc

# Paths
ZIMAGE_DIR=${PWD}/out-cepheus/arch/arm64/boot/

DATE_START=$(date +"%s")

echo -e '\033[1;33m' "===Making Kernel===$nocol"
echo -e '\033[1;0m' "$nocol"
make CC=clang CXX=clang++ O=out-cepheus $DEFCONFIG
make CC=clang CXX=clang++ O=out-cepheus $THREAD | tee ${PWD}/out-cepheus/kernel.log
echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;33m' "===Build Kernel Completed===$nocol"

echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;33m' "=====Copying Image.gz-dtb=====$nocol"
echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;38m' "$nocol"
cp $PWD/out-cepheus/arch/arm64/boot/Image.gz-dtb $ANYKERNEL3_DIR/
echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;33m' "===Wait Making Anykernel===$nocol"
echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;31m' "$nocol"
cd $ANYKERNEL3_DIR/
zip -r9 $FINAL_KERNEL_ZIP * -x README $FINAL_KERNEL_ZIP
cp $ANYKERNEL3_DIR/$FINAL_KERNEL_ZIP ${HOME}/CANBERRY7.0/Done/$FINAL_KERNEL_ZIP
echo -e '\033[1;0m' "$nocol"
echo -e '\033[01;33m' "===Completed Making Anykernel===$nocol"
cd ..
rm -rf $ANYKERNEL3_DIR/$FINAL_KERNEL_ZIP
rm -rf $ANYKERNEL3_DIR/Image.gz-dtb

DATE_END=$(date +"%s")
DIFF=$(($DATE_END - $DATE_START))
echo -e '\033[1;0m' "$nocol"
echo -e '\033[1;35m' "Time: $(($DIFF / 60)) minute(s) and $(($DIFF % 60)) seconds."
echo -e '\033[1;0m' "$nocol"
echo -e '\033[4;33m'
cd $ZIMAGE_DIR
ls -a
