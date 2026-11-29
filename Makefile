# CS24 self-study: build and test the assembly assignments.
#
#   make doctor                       check that the required tools are installed
#   make test                         build and run every assignment for ARCH
#   make test ARCH=arm64              same for ARM64 (cross-compile + qemu-user on an AMD64 host)
#   make test A=04-control-flow       only one assignment
#   make build A=04-control-flow      build without running
#   make -k test                      keep going after a failing assignment
#   make clean                        remove all build output
#
# Expected layout per assignment:
#   assignments/NN-name/common/*.c, *.h   C test harness (exactly one main)
#   assignments/NN-name/amd64/*.S         AMD64 GAS sources
#   assignments/NN-name/arm64/*.S         ARM64 GAS sources
# Output: assignments/NN-name/build/<arch>/test (git-ignored).
# C-only assignments (09-11) are not built by this Makefile.

.DEFAULT_GOAL := help

HOST_RAW := $(shell uname -m)
ifeq ($(HOST_RAW),x86_64)
  HOST := amd64
else ifneq ($(filter aarch64 arm64,$(HOST_RAW)),)
  HOST := arm64
else
  $(error Unsupported host architecture: $(HOST_RAW))
endif

ARCH ?= $(HOST)

ifeq ($(ARCH),amd64)
  TRIPLE := x86_64-linux-gnu
  QEMU   := qemu-x86_64
else ifeq ($(ARCH),arm64)
  TRIPLE := aarch64-linux-gnu
  QEMU   := qemu-aarch64
else
  $(error ARCH must be amd64 or arm64 (got '$(ARCH)'))
endif

ifeq ($(ARCH),$(HOST))
  CC      := gcc
  RUN     :=
  TOOLPFX :=
else
  CC      := $(TRIPLE)-gcc
  RUN     := $(QEMU) -L /usr/$(TRIPLE)
  TOOLPFX := $(TRIPLE)-
endif

CFLAGS ?= -g -Wall -Wextra
LDLIBS ?=

# Assignments that have at least one *.S file for the selected architecture.
ASSIGN_DIRS := $(sort $(foreach d,$(patsubst %/$(ARCH),%,$(wildcard assignments/*/$(ARCH))),$(if $(wildcard $(d)/$(ARCH)/*.S),$(d))))
ifdef A
  ASSIGN_DIRS := $(filter assignments/$(A),$(ASSIGN_DIRS))
  ifeq ($(ASSIGN_DIRS),)
    $(error No $(ARCH) sources found for assignment '$(A)' (expected assignments/$(A)/$(ARCH)/*.S))
  endif
endif

define ASSIGNMENT_template
.PHONY: build-$(1) test-$(1)
build-$(1): $(1)/build/$(ARCH)/test
test-$(1): $(1)/build/$(ARCH)/test
	@echo "==> $(1) [$(ARCH)]"
	$(RUN) $$<

$(1)/build/$(ARCH)/test: $$(wildcard $(1)/common/*.c) $$(wildcard $(1)/common/*.h) $$(wildcard $(1)/$(ARCH)/*.S)
	@mkdir -p $$(@D)
	$(CC) $(CFLAGS) -I$(1)/common -o $$@ $$(wildcard $(1)/common/*.c) $$(wildcard $(1)/$(ARCH)/*.S) $(LDLIBS)
endef

$(foreach d,$(ASSIGN_DIRS),$(eval $(call ASSIGNMENT_template,$(d))))

.PHONY: help build test clean doctor

help:
	@sed -n '2,/^$$/{s/^# \{0,1\}//;/^$$/d;p;}' $(firstword $(MAKEFILE_LIST))

build: $(addprefix build-,$(ASSIGN_DIRS))
ifeq ($(ASSIGN_DIRS),)
	@echo "No $(ARCH) assembly sources found under assignments/*/$(ARCH)/ - nothing to build."
endif

test: $(addprefix test-,$(ASSIGN_DIRS))
ifeq ($(ASSIGN_DIRS),)
	@echo "No $(ARCH) assembly sources found under assignments/*/$(ARCH)/ - nothing to test."
endif

clean:
	rm -rf assignments/*/build

doctor:
	@echo "Host: $(HOST)   Target: $(ARCH)"
	@missing=0; \
	for t in $(CC) $(TOOLPFX)as $(TOOLPFX)ld make $(if $(TOOLPFX),$(QEMU)); do \
	  if command -v $$t >/dev/null 2>&1; then echo "ok        $$t"; else echo "MISSING   $$t"; missing=1; fi; \
	done; \
	for t in gdb $(if $(TOOLPFX),gdb-multiarch); do \
	  if command -v $$t >/dev/null 2>&1; then echo "ok        $$t (optional)"; else echo "missing   $$t (optional)"; fi; \
	done; \
	exit $$missing
