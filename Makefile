# blood_photo: native photo editor and headless imaging engine in Blood (port of PhotoCraft)
.DEFAULT_GOAL := help
BLOOD    ?= $(HOME)/.local/blood/blood
export PATH := $(dir $(BLOOD)):$(PATH)
ifeq ($(shell command -v clang >/dev/null 2>&1 || echo no),no)
  ifneq ($(wildcard $(HOME)/.local/blood-ui-0.0.28/bin/ui-clang),)
    export BLOOD_CC ?= $(HOME)/.local/blood-ui-0.0.28/bin/ui-clang
  else ifneq ($(wildcard $(HOME)/.local/blood-ui/bin/ui-clang),)
    export BLOOD_CC ?= $(HOME)/.local/blood-ui/bin/ui-clang
  endif
endif

include lib.mk

NAME     := hphoto
PROGRAM  := $(CURDIR)/target/$(NAME)
BIN      := $(or $(PATH_BIN),$(HOME)/hero/bin)
UI_HOME  ?= $(if $(wildcard $(HOME)/.local/blood-ui-0.0.28),$(HOME)/.local/blood-ui-0.0.28,$(HOME)/.local/blood-ui)
M        ?=
OWN_LIBS := $(addprefix lib/,$(shell cat lib.own))
OWN      := app $(OWN_LIBS)

.PHONY: help build install check lint test test-libs test-app snap docs-check docs-build run push

help: ## Show available targets
	@echo "$(NAME): $$(sed -n 's/^description *= *"\(.*\)"/\1/p' hero_repo.toml | head -1)"
	@awk 'BEGIN {FS = ":.*## "} \
	  /^##@ / {printf "\n%s\n", substr($$0, 5)} \
	  /^[a-z][a-z0-9-]*:.*## / {printf "  make %-17s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

##@ Build
build: libs ## Build the hphoto desktop & CLI binary
	@[ -e package.lock ] || $(BLOOD) pkg lock
	@mkdir -p target
	@$(BLOOD_LIB)/scripts/build_window.py hphoto.main $(PROGRAM).new && mv -f $(PROGRAM).new $(PROGRAM)

install: build ## Build and install hphoto into ~/hero/bin
	@mkdir -p $(BIN)
	@cp $(PROGRAM) $(BIN)/$(NAME).new && mv -f $(BIN)/$(NAME).new $(BIN)/$(NAME)

##@ Check and test
lint: libs ## Lint app and all repo-owned libraries
	@for p in $(OWN); do $(BLOOD) lint $$p || exit 1; done

test-libs: libs ## Run unit tests for all pure Blood photo libraries
	@$(BLOOD) test --guard $(OWN_LIBS)

test-app: build ## Run hostless PoraUI harness tests for the hphoto desktop UI
	@if [ "$$(uname -s)" = Darwin ]; then $(BLOOD) test --guard app; \
	else cd "target/window-$$(sed -n 's/.*toolchain: *"\([^"]*\)".*/\1/p' workspace.blood)" && $(BLOOD) test --guard app; fi

test: test-libs test-app ## Run all library and UI harness tests

check: libs ## Type-check, lint, and test all packages
	@$(BLOOD) --all-errors check
	@$(MAKE) --no-print-directory lint
	@$(MAKE) --no-print-directory test

##@ Visual & Docs
snap: build ## Capture headless PNG screenshots of key editor scenes
	@mkdir -p target/snaps
	@for s in editor adjustments filters empty; do \
	  for th in dark light; do \
	    $(wildcard $(UI_HOME)/bin/ui-run) $(PROGRAM) --scene $$s --theme $$th --size 1280x820 --snap target/snaps/$${s}_$${th}.png || exit 1; \
	  done; \
	done
	@python3 -c 'import pathlib, struct; files = [f"target/snaps/{s}_{t}.png" for s in ("editor","adjustments","filters","empty") for t in ("dark","light")]; bad = [f for f in files if not pathlib.Path(f).read_bytes().startswith(b"\x89PNG\r\n\x1a\n") or len(pathlib.Path(f).read_bytes()) <= 2048 or struct.unpack(">II", pathlib.Path(f).read_bytes()[16:24])[0] < 1280]; assert not bad, f"invalid pngs: {bad}"; print(f"OK: verified {len(files)} PNG captures in target/snaps/")'

docs-check: ## Validate manual chapter ordering with hdocs
	@hdocs check docs/blood_photo_manual

docs-build: ## Build PDF and ebook manual with hdocs
	@hdocs build docs/blood_photo_manual --strict

##@ Run
run: build ## Build and launch Blood Photo
	@exec $(wildcard $(UI_HOME)/bin/ui-run) $(PROGRAM)

##@ Repo
push: libs-pushed ## Commit and push via lab
	@lab repo push . -m "$(or $(M),Update blood_photo)"
