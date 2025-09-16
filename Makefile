SHELL := /bin/bash

.PHONY: proto lint test dev run-pet-service docker-up docker-down tidy

proto:
	buf generate

lint:
	golangci-lint run ./...

run-pet-service:
	cd services/pets && go run ./cmd/petservice

test:
	go test ./...

dev: docker-up run-pet-service

docker-up:
	docker compose up -d postgres

docker-down:
	docker compose down

tidy:
	cd services/pets && go mod tidy
