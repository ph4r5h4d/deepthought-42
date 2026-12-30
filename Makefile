UNAME_S := $(shell uname -s)

.PHONY: all native darwin linux run clean

all: native

native:
ifeq ($(UNAME_S),Darwin)
	@$(MAKE) darwin
else ifeq ($(UNAME_S),Linux)
	@$(MAKE) linux
else
	$(error DeepThought-42 supports macOS and Linux ARM64 only (got $(UNAME_S)))
endif

darwin:
	@mkdir -p build
	as -arch arm64 src/print42_darwin_arm64.s -o build/print42.o
	ld build/print42.o -o build/print42 -lSystem -syslibroot "$$(xcrun --sdk macosx --show-sdk-path)" -e _main -arch arm64
	@echo "Darwin ARM64 inference engine ready: ./build/print42"

linux:
	@mkdir -p build
	as src/print42_linux_arm64.s -o build/print42.o
	ld build/print42.o -o build/print42
	@echo "Linux ARM64 inference engine ready: ./build/print42"

run: native
	./build/print42

clean:
	rm -rf build
