# Template repository tasks. A generated project has its own Makefile ({{cookiecutter.project_slug}}/Makefile).
.DEFAULT_GOAL := help
BAKE_DIR ?= $(HOME)/.cache/ai-circus-template-bake

.PHONY: help bake check docs docs-build clean all test

all: check docs-build ## Everything CI checks: bake + check a project, and build the docs website

test: check ## Alias of check

help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

bake: ## Generate a project with the default answers into BAKE_DIR/baked-app
	@test -n "$(BAKE_DIR)" && rm -rf "$(BAKE_DIR)/baked-app" && mkdir -p "$(BAKE_DIR)"
	@uvx cookiecutter . --no-input -o "$(BAKE_DIR)" project_name="baked-app"

check: bake ## Bake a project and run its own install, check and run, as Template CI does
	@cd "$(BAKE_DIR)/baked-app" && $(MAKE) install && $(MAKE) check && $(MAKE) run
	@cd "$(BAKE_DIR)/baked-app" && test -z "$$(git status --porcelain)" || { echo "❌ make check modified the fresh project"; exit 1; }
	@echo "✓ Template check complete"

docs: ## Serve the documentation website with live reload (mkdocs.yml)
	@NO_MKDOCS_2_WARNING=1 uv run mkdocs serve --strict

docs-build: ## Build the documentation website into site/ with --strict, as CI does
	@NO_MKDOCS_2_WARNING=1 uv run mkdocs build --strict --clean

clean: ## Remove the baked project and the built site
	@test -n "$(BAKE_DIR)" && rm -rf "$(BAKE_DIR)/baked-app"
	@rm -rf site
