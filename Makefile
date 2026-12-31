QUOTE_DIR ?= $(HOME)/documents/pedalboard-quote-kit-v1

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help

.PHONY: quote
quote: ## Collect the files for an assembly quote in QUOTE_DIR
	mise exec -- scripts/quote "$(QUOTE_DIR)"
