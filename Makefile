# Based on the Makefile example posted here: https://www.mohitkhare.com/blog/go-makefile/
APP=go-avorion-trader
BIN_DIR=./bin
APP_EXECUTABLE="${BIN_DIR}/${APP}"
SHELL := /bin/bash # Use bash for shell


check-quality: ## runs formatting, vetting on the code
	make fmt
	make vet

vet: ## Vets the code for common mistakes
	go vet ./...

fmt: ## formatting
	go fmt ./...

tidy: ## fix go.mod dependency issues
	go mod tidy

test: ## Run tests, generate coverage report
	make tidy
	go test -v ./... -coverprofile=coverage.out -json > report.json

coverage: ## display coverage in html mode
	make test
	go tool cover -html=coverage.out

build: ## build the program
	mkdir -p ${BIN_DIR}
	go build -o ${APP_EXECUTABLE}
	@echo "Build passed"

run: ## runs the executable
	make build
	chmod +x ${APP_EXECUTABLE}
	$(APP_EXECUTABLE) $(go_args)

clean: ## cleans up build dependencies
	go clean
	rm -rf ${BIN_DIR}
	rm -f coverage*.out

##
## DB migration - Requires GOOSE* environment variables to be set
migrate: ## migrate database to latest version. 
	#Note: requires goose environment variables to be set.
	goose up

rollback: ## rollback DB to previous version
	goose down

reset: ## reset DB
	goose reset

## All
.PHONY:all test build
all: ## runs setup, quality checks and builds
	make check-quality
	make test
	make build

## help
.PHONY: help
help: ## Show this.
	@echo ''
	@echo 'Usage:'
	@echo '  make <target>'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} { \
		if (/^[a-zA-Z_-]+:.*?##.*$$/) {printf "    %-20s %s\n", $$1, $$2} \
		else if (/^## .*$$/) {printf "\n  %s\n", substr($$1,4)} \
		}' $(MAKEFILE_LIST)
