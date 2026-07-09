SHELL := /bin/sh

# TOOLS

CTRTOOl := ./ctrtool

# INPUT

CIA := nsmb2.cia

# GENERATED

MAIN_CONTENT := contents.0000.00000000
CXI := nsmb2.cxi

ROMFS_DIR := romfs
EXEFS_DIR := exefs
EXHEADER := exheader.bin

# prevent dump from overwriting romfs/exefs
DUMP_STAMP := .dump_stamp

# TARGETS

.PHONY: all clean-dump

dump: $(DUMP_STAMP)

$(DUMP_STAMP): $(CIA) $(CTRTOOL)
	$(CTRTOOL) --contents=contents $(CIA)
	mv contents.0000.00000000 $(CXI)
	$(CTRTOOL) \
		--romfsdir=romfs \
		--exefsdir=exefs \
		--exheader=exheader.bin \
		$(CXI)
	touch $(DUMP_STAMP)

clean-dump:
	rm -rf romfs exefs
	rm -f exheader.bin
	rm -f nsmb2.cxi
	rm -f contents.*
	rm -f $(DUMP_STAMP)
