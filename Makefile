BUILD_SCRIPT := utils/build-page.sh
UPLOAD_SCRIPT := utils/upload.sh
HEADER_HTML := templates/header.html
FOOTER_HTML := templates/footer.html

build: $(patsubst source/%,build/%,$(shell find source -type f))

build/%.html: source/%.html ${HEADER_HTML} ${FOOTER_HTML} Makefile
	@mkdir -p $(dir $@)
	sh ${BUILD_SCRIPT} $< | prettier --parser html > $@

build/%: source/%
	cp $< $@

serve:
	python -m http.server -d build

watch:
	find source ${HEADER_HTML} ${FOOTER_HTML} Makefile -type f | entr make build

clean:
	rm -rf build

deploy:
	sh ${UPLOAD_SCRIPT}
	make clean
	git add --all
	git commit
	git push

.PHONY: build serve watch clean deploy
