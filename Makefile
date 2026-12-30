.PHONY: help setup teardown test test-file

help:
	@printf '%s\n' \
	  'make help                               Show local commands' \
	  'make setup [MODE=deps]                  Check prerequisites for local tests' \
	  'make test                               Run the push tests against a temporary Git repository' \
	  'make test-file FILE=tests/push.test.sh  Run the selected test script' \
	  'make teardown                           Nothing to clean up after setup' \
	  'No local service, lint or typecheck is configured.'

setup:
	@for tool in bash git base64; do \
		command -v "$$tool" >/dev/null || { echo "Install $$tool and rerun make setup" >&2; exit 1; }; \
	done

teardown:
	@echo 'Setup creates no persistent resources.'

unexport FILE

ifeq ($(value FILE),tests/push.test.sh)
test-file: test
else
test-file:
	$(error Usage: make test-file FILE=tests/push.test.sh)
endif

test:
	@tests/push.test.sh
