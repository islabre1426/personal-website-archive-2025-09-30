build: $(patsubst source/%,build/%,$(shell find source -type f))

build/%.html: source/%.html header.html footer.html Makefile
	@mkdir -p $(dir $@)
	sh build_html.sh $< | prettier --parser html > $@

build/%: source/%
	cp $< $@

serve:
	python -m http.server -d build

watch:
	find source header.html footer.html Makefile -type f | entr make build

clean:
	rm -rf build

deploy:
	neocities push build
	make clean
	git add --all
	git commit
	git push

.PHONY: build serve watch clean deploy
