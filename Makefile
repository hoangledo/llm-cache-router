.PHONY: run build test bench lint vet fmt clean

BINARY=bin/llm-cache-router
MAIN=cmd/server/main.go

build:
	go build -o $(BINARY) $(MAIN)

run:
	go run $(MAIN)

test:
	go test ./... -v -race

vet:
	go vet ./...

fmt:
	gofmt -w .

lint:
	golangci-lint run ./...

bench:
	@DATE=$$(date +%Y-%m-%d); \
	go test ./bench/... -bench=. -benchmem -count=3 \
	  | tee bench/results/$$DATE.txt; \
	echo "==> Results saved to bench/results/$$DATE.txt"

clean:
	rm -rf bin/
