CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5036-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5036 demo
grafico:
	./bin/ara5036 grafico assets/grafico.svg
serve:
	./bin/ara5036 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5036 demo
	./bin/ara5036 grafico /tmp/ara5036-grafico.svg
	diff assets/grafico.svg /tmp/ara5036-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5036-bin
clean:
	rm -f bin/ara5036-bin
