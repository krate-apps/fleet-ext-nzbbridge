.PHONY: build test pack docs-config
build:
	mkdir -p bin
	go build -trimpath -o bin/nzb2torrent-worker ./cmd/nzbbridge-worker

test:
	go test ./...

pack:
	bash scripts/pack.sh dist

docs-config:
	python3 scripts/gen-readme-config.py .
