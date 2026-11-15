.PHONY: build test pack
build:
	mkdir -p bin
	go build -trimpath -o bin/nzbbridge-worker ./cmd/nzbbridge-worker

test:
	go test ./...

pack:
	bash scripts/pack.sh dist
