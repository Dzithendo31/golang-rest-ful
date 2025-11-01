APP_NAME=server
PKG=github.com/Dzithendo31/golang-rest-ful
MAIN=./cmd/api
IMAGE?=mini-gin-docker:latest

.PHONY: run build test docker-build docker-run tidy

run:
	@go run $(MAIN)

build:
	@CGO_ENABLED=0 go build -ldflags="-s -w" -o $(APP_NAME) $(MAIN)

test:
	@go test ./...

tidy:
	@go mod tidy

docker-build:
	@docker build -t $(IMAGE) .

docker-run:
	@docker run --rm -p 8080:8080 --env-file .env $(IMAGE)
