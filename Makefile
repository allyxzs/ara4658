CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4658-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4658 demo
grafico:
	./bin/ara4658 grafico assets/grafico.svg
serve:
	./bin/ara4658 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4658 demo
	./bin/ara4658 grafico /tmp/ara4658-grafico.svg
	diff assets/grafico.svg /tmp/ara4658-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4658-bin
clean:
	rm -f bin/ara4658-bin
