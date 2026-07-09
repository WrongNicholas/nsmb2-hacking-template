SHELL := /bin/sh

# ---------------------------------------------------------------------
#  COLORS
# ---------------------------------------------------------------------
BOLD    := \033[1m
RESET   := \033[0m
CYAN    := \033[36m
MAGENTA := \033[35m
YELLOW  := \033[33m
BLUE    := \033[34m
GREEN   := \033[32m
RED     := \033[31m

# ---------------------------------------------------------------------
# TOOLS
# ---------------------------------------------------------------------
CTRTOOL := ./ctrtool
DSTOOL := ./3dstool
MAKEROM := ./makerom

# ---------------------------------------------------------------------
# ORIGINAL GAME
# ---------------------------------------------------------------------
CIA     := nsmb2.cia
CXI     := nsmb2.cxi

# optional secondary content, usually electronic manual or something
MANUAL := contents.0001.00000001

DUMP_STAMP := .dumped

# ---------------------------------------------------------------------
# BUILD OUTPUTS
# ---------------------------------------------------------------------

BUILD_DIR := build

NCCH_HEADER := $(BUILD_DIR)/ncch-header.bin
ORIGINAL_EXEFS := $(BUILD_DIR)/original-exefs.bin
EXEFS_HEADER := $(BUILD_DIR)/exefs-header.bin


BUILT_ROMFS := $(BUILD_DIR)/romfs.bin
BUILT_EXEFS := $(BUILD_DIR)/exefs.bin
BUILT_CXI := $(BUILD_DIR)/nsmb2-modified.cxi

OUTPUT_CIA := nsmb2-modified.cia

# ---------------------------------------------------------------------
# TARGETS
# ---------------------------------------------------------------------

.DEFAULT_GOAL := help
.PHONY: dump headers romfs exefs cxi rebuild
.PHONY: clean-dump clean-build clean

# extract the original cia
dump: $(DUMP_STAMP)

# extract the headers needed by 3dstool
headers: $(DUMP_STAMP) $(DSTOOL) $(BUILD_DIR)
	@echo "==> Extracting build headers..."

	$(DSTOOL) -xvtf cxi $(CXI) \
		--header $(NCCH_HEADER) \
		--exefs $(ORIGINAL_EXEFS)

	$(DSTOOL) -xvtf exefs $(ORIGINAL_EXEFS) \
		--header $(EXEFS_HEADER)

# pack the modified romfs dir
romfs: $(DUMP_STAMP) $(DSTOOL) $(BUILD_DIR)
	@echo "==> Rebuilding RomFS..."

	rm -f $(BUILT_ROMFS)
	
	$(DSTOOL) -cvtf romfs $(BUILT_ROMFS) \
		--romfs-dir romfs

# pack the modified exefs dir
exefs: headers
	@echo "==> Rebuilding ExeFS..."
	
	rm -f $(BUILT_EXEFS)

	$(DSTOOL) -cvtf exefs $(BUILT_EXEFS) \
		--header $(EXEFS_HEADER) \
		--exefs-dir exefs

# combine rebuilt RomFS and ExeFS into CXI
cxi: romfs exefs
	@echo "==> Rebuilding CXI..."

	rm -f $(BUILT_CXI)
	
	$(DSTOOL) -cvtf cxi $(BUILT_CXI) \
		--header $(NCCH_HEADER) \
		--exh exheader.bin \
		--exefs $(BUILT_EXEFS) \
		--romfs $(BUILT_ROMFS) \
		--not-encrypt

#package rebuilt CXI into CIA
rebuild: cxi $(MAKEROM)
	@echo "==> Building CIA..."

	rm -f $(OUTPUT_CIA)

	@if [ -f "$(MANUAL)" ]; then \
		echo "Including $(MANUAL)..."; \
		$(MAKEROM) -f cia \
			-o $(OUTPUT_CIA) \
			-target t \
			-i $(BUILT_CXI):0:0 \
			-i $(MANUAL):1:1; \
	else \
				echo "No manual content found, building with main CXI only..."; \
				$(MAKEROM) -f cia \
					-o $(OUTPUT_CIA) \
					-target t \
					-i $(BUILT_CXI):0:0; \
	fi

	@echo "==> ..."
	@echo "Build complete: $(OUTPUT_CIA)"

# ---------------------------------------------------------------------
#  ORIGINAL CIA EXTRACTION
# ---------------------------------------------------------------------

$(DUMP_STAMP): $(CIA) $(CTRTOOL)
	@echo "==> Extracting $(CIA)..."

	$(CTRTOOL) --contents=contents $(CIA)

	mv contents.0000.00000000 $(CXI)
	$(CTRTOOL) \
		--romfsdir=romfs \
		--exefsdir=exefs \
		--exheader=exheader.bin \
		$(CXI)

	touch $(DUMP_STAMP)

# ---------------------------------------------------------------------
#  BUILD DIRECTORY
# ---------------------------------------------------------------------

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)


# ---------------------------------------------------------------------
#  CLEANS
# ---------------------------------------------------------------------

clean-build:
	rm -rf $(BUILD_DIR)
	rm -f $(OUTPUT_CIA)

clean-dump:
	rm -rf romfs exefs
	rm -f exheader.bin
	rm -f nsmb2.cxi
	rm -f contents.*
	rm -f $(DUMP_STAMP)

clean: clean-build clean-dump

# ---------------------------------------------------------------------
#  HELP
# ---------------------------------------------------------------------
# displays available commands
.PHONY: help
help:
	@echo "$(BOLD)Main Commands:$(RESET)"
	@echo "These are the only commands you should normally need:"
	@echo
	@echo "  $(CYAN)make dump$(RESET)         - extract RomFS and ExeFS from nsmb2.cia"
	@echo "  $(MAGENTA)make rebuild$(RESET)      - rebuild nsmb2-modified.cia"
	@echo
	@echo "$(BOLD)Extra Commands:$(RESET)"
	@echo "These run individual steps and can be useful for troubleshooting:"
	@echo
	@echo "  $(YELLOW)make romfs$(RESET)        - rebuild the RomFS"
	@echo "  $(BLUE)make exefs$(RESET)        - rebuild the ExeFS"
	@echo "  $(GREEN)make cxi$(RESET)          - rebuild the CXI"
	@echo "  $(CYAN)make headers$(RESET)      - extract headers needed for rebuilding"
	@echo
	@echo "  $(GREEN)make help$(RESET)         - show this help message"
	@echo
	@echo "$(BOLD)Cleanup Commands:$(RESET)"
	@echo
	@echo "  $(YELLOW)make clean-build$(RESET)  - remove generated build files"
	@echo "  $(RED)make clean-dump$(RESET)   - remove extracted game files"
	@echo "  $(RED)make clean$(RESET)        - remove all extracted and generated files"
