#!/bin/sh

find_objcopy() {

	for s in \
		${HOST_DIR}/bin/riscv64-unknown-linux-gnu-objcopy \
		${HOST_DIR}/bin/riscv64-buildroot-linux-gnu-objcopy \
		${HOST_DIR}/bin/riscv64-buildroot-linux-uclibc-objcopy \
		${HOST_DIR}/bin/riscv64-linux-objcopy \
		${HOST_DIR}/bin/riscv32-unknown-linux-gnu-objcopy \
		${HOST_DIR}/bin/riscv32-buildroot-linux-gnu-objcopy \
		${HOST_DIR}/bin/riscv32-buildroot-linux-uclibc-objcopy \
		${HOST_DIR}/bin/riscv32-linux-objcopy
	do
		if [ -e $s ] ; then
			echo -n $s
			return 0
		fi
	done

	return 1
}

OBJCOPY=$(find_objcopy)

if [ "$?" -ne "0" ] ; then
	echo "Failed to find objcopy for target binaries..."
	exit 1
fi

# generate kernel images
if [ -e ${BINARIES_DIR}/vmlinux ] ; then
	${OBJCOPY}  -O binary ${BINARIES_DIR}/vmlinux ${BINARIES_DIR}/vmlinux.bin
	${OBJCOPY}  -O binary -R .note -R .note.gnu.build-id -R .comment -S ${BINARIES_DIR}/vmlinux ${BINARIES_DIR}/Image
fi
