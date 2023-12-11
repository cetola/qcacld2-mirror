
export CROSS_COMPILE=aarch64-linux-gnu-
export ARCH=arm64
export KERNEL_SRC=$PWD/../linux
export CONFIG_CLD_HL_SDIO_CORE=y
export CONFIG_FORCE_MLO_SUPPORT=y
make clean
make -j8

