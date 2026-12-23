CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3935-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3935 demo
grafico:
	./bin/ara3935 grafico assets/grafico.svg
serve:
	./bin/ara3935 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3935 demo
	./bin/ara3935 grafico /tmp/ara3935-grafico.svg
	diff assets/grafico.svg /tmp/ara3935-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3935-bin
clean:
	rm -f bin/ara3935-bin
