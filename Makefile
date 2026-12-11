# Out-of-tree build:
#   make KERNEL_SRC=<kernel source> M=$(pwd) [O=<kernel build dir>]
# Tool variables given on the command line (CC, LD, ...) reach the
# kernel's make through MAKEFLAGS, so they are not repeated here.

KERNEL_SRC ?= /lib/modules/$(shell uname -r)/build
M ?= $(CURDIR)

KBUILD_OPTIONS := WLAN_ROOT=$(abspath $(M))
KBUILD_OPTIONS += MODNAME=wlan
KBUILD_OPTIONS += CONFIG_PRONTO_WLAN=m

default: all

all:
	$(MAKE) -C $(KERNEL_SRC) M=$(abspath $(M)) $(KBUILD_OPTIONS) modules

modules_install:
	$(MAKE) INSTALL_MOD_STRIP=1 -C $(KERNEL_SRC) M=$(abspath $(M)) $(KBUILD_OPTIONS) modules_install

clean:
	$(MAKE) -C $(KERNEL_SRC) M=$(abspath $(M)) $(KBUILD_OPTIONS) clean
