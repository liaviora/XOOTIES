#!/bin/bash
rm .version

clear
cd ~/CANBERRY7.0/
cp -v Makefile.clang11 Makefile

# Resources
THREAD="-j2"
KERNEL="Image"
DTBIMAGE="dtb"

export CLANG_PATH=~/toolchain/Clang-11/bin/
export PATH=${CLANG_PATH}:${PATH}
export CLANG_TRIPLE=aarch64-linux-gnu-
export CROSS_COMPILE=${HOME}/toolchain/aarch64-linux-android-4.9/bin/aarch64-linux-android-
export CROSS_COMPILE_ARM32=${HOME}/toolchain/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
export KBUILD_COMPILER_STRING=${HOME}/toolchain/Clang-11/bin/clang --version | head -n 1 | perl -pe 's/\(http.*?\)//gs' | sed -e 's/  */ /g' -e 's/[[:space:]]*$//'
export CXXFLAGS="$CXXFLAGS -fPIC"
export DTC_EXT=${HOME}/toolchain/dtc/dtc-1.4.4/prebuilt/dtc

DEFCONFIG="raphael_user_defconfig"

# Paths
KERNEL_DIR=`pwd`
ZIMAGE_DIR="${HOME}/CANBERRY7.0/out-raphael/arch/arm64/boot/"

# Kernel Details
VER=".7.0"

# Vars
BASE_AK_VER="CANBERRY"
AK_VER="$BASE_AK_VER$VER"
export LOCALVERSION=~`echo $AK_VER`
export ARCH=arm64
export SUBARCH=arm64
export KBUILD_BUILD_USER=|Lovietanindi
export KBUILD_BUILD_HOST=Fedora41

DATE_START=$(date +"%s")

echo -e "${green}"
echo "-------------------"
echo "Making Kernel:"
echo "-------------------"
echo -e "${restore}"

echo
make CC=clang CXX=clang++ O=out-raphael $DEFCONFIG
make CC=clang CXX=clang++ O=out-raphael $THREAD 2>&1 | tee ${HOME}/CANBERRY7.0/out-raphael/kernel.log

echo -e "${green}"
echo "-------------------"
echo "Build Completed in:"
echo "-------------------"
echo -e "${restore}"

DATE_END=$(date +"%s")
DIFF=$(($DATE_END - $DATE_START))
echo "Time: $(($DIFF / 60)) minute(s) and $(($DIFF % 60)) seconds."
echo
cd $ZIMAGE_DIR
ls -a
