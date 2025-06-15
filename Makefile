build: $(patsubst source/%,build/%,$(shell find source -type f))

build/%.html: source/%.html header.html footer.html Makefile
	@mkdir -p $(dir $@)
	TITLE="$$(sed -nE "s|^[[:space:]]+<h1>(.*)</h1>$$|\1|p" $<)";\
		  sed "s/{{TITLE}}/$$TITLE/" header.html | cat - $< footer.html > $@

build/index.html: source/index.html header.html footer.html Makefile
	@mkdir -p $(dir $@)
	sh update-home.sh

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

.PHONY: build serve watch clean
