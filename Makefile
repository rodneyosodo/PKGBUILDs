MAINTAINER_NAME := $(shell git config user.name 2>/dev/null)
MAINTAINER_EMAIL := $(shell git config user.email 2>/dev/null)
MAINTAINER := $(if $(MAINTAINER_NAME),$(MAINTAINER_NAME) <$(MAINTAINER_EMAIL)>,Your Name <youremail@domain.com>)

# Every directory with a PKGBUILD, in the order the shell expands them.
PACKAGES := $(patsubst %/PKGBUILD,%,$(wildcard */PKGBUILD))

.PHONY: help create check srcinfo verify clean hooks

help: ## Show this help
	@echo ""
	@awk 'BEGIN {FS = ":.*##"; printf "Usage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-28s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

create: ## Create a new package (Usage: make create name=<package-name>)
	@if [ ! -f /etc/arch-release ]; then \
		echo "Error: Only supported on Arch Linux"; exit 1; fi
	@[ -n "$(name)" ] || (echo "Error: Usage: make create name=<pkgname>" && exit 1)
	@mkdir -p $(name); \
	sed -e "s|^# Maintainer:.*|# Maintainer: $(MAINTAINER)|" \
	    -e "s|pkgname=NAME|pkgname=$(name)|" \
	    -e "s|pkgver=VERSION|pkgver=1.0.0|" \
	    -e 's|pkgdesc=""|pkgdesc="$(name) description"|' \
	    /usr/share/pacman/PKGBUILD.proto > $(name)/PKGBUILD; \
	echo "Created $(name)/PKGBUILD"

check: ## Lint every PKGBUILD and fail if a .SRCINFO is stale
	@set -e; for pkg in $(PACKAGES); do \
		echo "==> $$pkg"; \
		bash .github/scripts/namcap.sh "$$pkg/PKGBUILD"; \
		tmp=$$(mktemp); \
		(cd "$$pkg" && makepkg --printsrcinfo) >"$$tmp"; \
		if ! diff -u "$$pkg/.SRCINFO" "$$tmp"; then \
			rm -f "$$tmp"; \
			echo "error: $$pkg/.SRCINFO is out of date; run 'make srcinfo'" >&2; \
			exit 1; \
		fi; \
		rm -f "$$tmp"; \
	done

srcinfo: ## Regenerate every .SRCINFO from its PKGBUILD
	@set -e; for pkg in $(PACKAGES); do \
		echo "==> $$pkg"; \
		(cd "$$pkg" && makepkg --printsrcinfo > .SRCINFO); \
	done

verify: ## Download and verify every package's sources
	@set -e; for pkg in $(PACKAGES); do \
		echo "==> $$pkg"; \
		(cd "$$pkg" && makepkg --verifysource); \
	done

clean: ## Remove makepkg output and downloaded sources
	@rm -rf $(addsuffix /src,$(PACKAGES)) $(addsuffix /pkg,$(PACKAGES)) $(addsuffix /out,$(PACKAGES)) \
		$(addsuffix /squashfs-root,$(PACKAGES)) $(addsuffix /ladybird,$(PACKAGES))

hooks: ## Install the tracked git hooks (git config core.hooksPath)
	git config core.hooksPath .githooks
	chmod +x .githooks/*
