# devkitPro / devkitARM 3DS homebrew build
# Run from the devkitPro MSYS2 environment: make

.SUFFIXES:

ifeq ($(strip $(DEVKITPRO)),)
$(error "DEVKITPRO is not set. Install devkitPro and run in its MSYS2 environment")
endif

include $(DEVKITPRO)/devkitARM/3ds_rules

TARGET      := odyssey-3ds
BUILD       := build
SOURCES     := source
DATA        := assets
INCLUDES    :=

APP_TITLE       := Odyssey 3DS
APP_DESCRIPTION := Original low-poly 3D homebrew prototype
APP_AUTHOR      := Odyssey 3DS Project

CFLAGS      := -g -Wall -O2 -mword-relocations -ffunction-sections
CFLAGS      += $(INCLUDE) -D__3DS__
CXXFLAGS    := $(CFLAGS) -fno-rtti -fno-exceptions
ASFLAGS     := -g $(ARCH)
LDFLAGS     := -specs=3dsx.specs -g $(ARCH) -Wl,-Map,$(notdir $*.map)

LIBS        := -lctru -lm
LIBDIRS     :=

# The standard 3ds_rules makefile creates the .3dsx and .smdh.
# This extra target packages the homebrew .3dsx as an installable CIA.
.PHONY: all clean cia
all: $(TARGET).3dsx

cia: $(TARGET).cia

$(TARGET).cia: $(TARGET).3dsx $(TARGET).smdh
	@echo "Packaging homebrew CIA..."
	makerom -f cia -o $@ -target t -i $(TARGET).smdh:0 -DAPP_ENCRYPTED=false

clean:
	@rm -rf $(BUILD) $(TARGET).3dsx $(TARGET).smdh $(TARGET).elf $(TARGET).cia

# Include generated dependency rules if present.
-include $(BUILD)/*.d
