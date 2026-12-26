TARGET		:= celeste64_ps3
BUILD		:= build
SOURCES		:= source
DATA		:= data
INCLUDES	:=

TITLE		:= Celeste64 PS3 Base
APPID		:= C64PS3001

ifneq ($(BUILD),$(notdir $(CURDIR)))
export OUTPUT	:= $(CURDIR)/$(TARGET)
export VPATH	:= $(foreach dir,$(SOURCES),$(CURDIR)/$(dir)) $(foreach dir,$(DATA),$(CURDIR)/$(dir))
export BUILDDIR	:= $(CURDIR)/$(BUILD)
export DEPSDIR	:= $(BUILDDIR)

CFILES		:= $(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OBJS		:= $(CFILES:.c=.o)

export LDFLAGS	:= -L$(PSL1GHT)/ppu/lib -lrsx -lgcm_sys -lpad -lsysutil -lsysmodule -lnet -lm -lc

.PHONY: all clean pkg

all: $(BUILD)
	@$(MAKE) --no-print-directory -C $(BUILD) -f $(CURDIR)/Makefile pkg

$(BUILD):
	@[ -d $@ ] || mkdir -p $@

pkg:
	@echo "Configura aqui o empacotamento PKG/SELF conforme a imagem do workflow."

clean:
	@rm -rf $(BUILD) $(TARGET).elf $(TARGET).self $(TARGET).pkg

else
include $(PSL1GHT)/ppu/Makefile
endif
