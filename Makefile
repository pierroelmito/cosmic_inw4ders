
build/cosmic-inw4ders.wasm: build/cosmic-inw4ders-base.wasm src/w4/*.wat
	@wasm-merge \
		./src/w4/ctx.wat init \
		./build/cosmic-inw4ders-base.wasm app \
		-o build/cosmic-inw4ders.wasm \
		--enable-bulk-memory \
		--enable-nontrapping-float-to-int \
		--disable-gc \
		--disable-threads

build/cosmic-inw4ders-base.wasm: src/*.odin
	@-mkdir -p build
	@odin build src \
		-out:build/cosmic-inw4ders-base.wasm \
		-o:speed\
		-target:freestanding_wasm32 \
		-no-entry-point \
		-extra-linker-flags:"--import-memory -zstack-size=14752 --initial-memory=65536 --max-memory=65536 --stack-first --lto-O3 --gc-sections --strip-all"

run: build/cosmic-inw4ders.wasm
	@w4 run-native build/cosmic-inw4ders.wasm

clean:
	@rm -rf build

.phony: clean run

