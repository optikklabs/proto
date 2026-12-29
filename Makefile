.PHONY: generate lint breaking clean

PROTO_FILES := $(shell find proto -name '*.proto' | sort)
GOPATH_BIN := $(shell go env GOPATH)/bin

generate:
	mkdir -p gen/go
	PATH="$(GOPATH_BIN):$$PATH" protoc \
		-I proto \
		--go_out=gen/go --go_opt=paths=source_relative \
		--go-grpc_out=gen/go --go-grpc_opt=paths=source_relative \
		$(PROTO_FILES)

lint:
	buf lint

breaking:
	buf breaking --against '.git#branch=main'

clean:
	rm -rf gen
