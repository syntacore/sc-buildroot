# sc-buildroot


## Overview

Buildroot fork for building Linux kernels and root filesystem images customized for Syntacore FPGA prototypes:
* predefined set of build configurations customized for evaluation and testing that use Syntacore toolchains as external Buildroot toolchains

### Prerequisites

1. Ubuntu 22+ for a Linux x86_64 host or a similar WSL machine
2. 15 Gigabytes of free space
3. Install Buildroot dependencies according to official manual: [System requirements](https://buildroot.org/downloads/manual/manual.html#requirement)
4. [Syntacore Development Toolkit (SC-DT)]( https://syntacore.com/tools/development-tools) for Linux x86_64 hosts.

### Build

This section provides basic commands required to start building images.

1. Setup environment for SC-DT (follow the SC-DT User Guide, chapter Configuring Environment Variables)

2. Clone sc-buildroot repository to /path/to/work
   ```bash
   $ cd /path/to/work
   $ git clone https://github.com/syntacore/sc-buildroot.git
   ```
   Currently sc-buildroot fork is based on the top of Buildroot release 2025.08.x, default branch is 2025.08.x.

3. Select custom Syntacore build configuration
   ```bash
   $ make scr_rv64_scdt_defconfig
   ```

4. Setup path to locally installed SC-DT toolchain
   ```bash
   $ ./utils/config --set-str BR2_TOOLCHAIN_EXTERNAL_PATH $SC_DT_PATH
   ```

5. Optional: tune Buildroot configuration, e.g. add change SCBL platform or add more packages to the rootfs image
   ```bash
   $ make menuconfig
   ```

6. Build images
   ```bash
   $ make
   ```

7. Check images
   ```bash
   $ ls output/images
     Image  rootfs.cpio  rootfs.ext2  rootfs.ext4  rootfs.tar  u-boot.bin  vcu118_scr7_l2  vmlinux
   ```

### Supported configurations

Current list of custom build configurations supported by Syntacore fork:

| Configuration                      | Arch | Toolchain                                              | Bootflow                          | Additional software             | Comments                           |
|------------------------------------|:----:|:-------------------------------------------------------|:---------------------------------:|:-------------------------------:|:----------------------------------:|
| scr_rv32_l2_scbl_defconfig         | RV32 | Syntacore sc-devtoolkit 2025.12 preinstalled toolchain | SCBL/U-Boot/Linux                 | perf and basic test tools       |                                    |
| scr_rv64_l2_scbl_defconfig         | RV64 | Syntacore sc-devtoolkit 2025.12 preinstalled toolchain | SCBL/U-Boot/Linux                 | perf and basic test tools       |                                    |
| scr_rv32_l2_miniboot_defconfig     | RV32 | Syntacore sc-devtoolkit 2025.12 preinstalled toolchain | Miniboot/DTB/OpenSBI/U-Boot/Linux | perf and basic test tools       |                                    |
| scr_rv64_l2_miniboot_defconfig     | RV64 | Syntacore sc-devtoolkit 2025.12 preinstalled toolchain | Miniboot/DTB/OpenSBI/U-Boot/Linux | perf and basic test tools       |                                    |
| scr_rv64_l3_miniboot_defconfig     | RV64 | Syntacore sc-devtoolkit 2025.12 preinstalled toolchain | Miniboot/DTB/OpenSBI/U-Boot/Linux | perf and basic test tools       |                                    |
| scr_rv32_bootlin_defconfig         | RV32 | Bootlin stable RISC-V toolchain                        | U-Boot/Linux (incomplete)         | basic test tools                |                                    |
| scr_rv64_bootlin_defconfig         | RV64 | Bootlin stable RISC-V toolchain                        | U-Boot/Linux (incomplete)         | basic test tools                |                                    |

Notes
* Current Linux kernel is LTS v6.12.x with patches required to support Syntacore SCRx cores, see  [syntacore/linux](https://github.com/syntacore/linux) repository
* If not explicitly stated in comments, Linux kernel includes built-in rootfs ramdisk
