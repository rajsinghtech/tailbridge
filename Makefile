.PHONY: build test lint clean bridge-test

build:
	go build -o tailbridge ./cmd/tailbridge/

test:
	go test -race ./...

lint:
	golangci-lint run

clean:
	rm -f tailbridge

bridge-test:
	./integration_test/run-bridge-tests.sh
