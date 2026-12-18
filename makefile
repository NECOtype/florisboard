base-temp := template.json
bl-temp := template-borderless.json
extension := ./extension.json
out-dir := ./stylesheets

build: bordered
	echo "Package files into importable flex archive"
	zip -j rosepine-$(GITHUB_REF_NAME).flex $(out-dir)/rose-pine/* $(out-dir)/rose-pine-moon/* $(out-dir)/rose-pine-dawn/* $(extension)

bordered: borderless
	echo "Buidling bordered variant..."
	bloom build $(base-temp) -o $(out-dir) --format rgb --plain --prefix + --skip-readme-update

borderless:
	echo "Buidling borderless variant..."
	bloom build $(bl-temp) -o $(out-dir) --format rgb --plain --prefix + --skip-readme-update
	@for f in $(out-dir)/*/*.json; do mv "$$f" "$${f%.json}-borderless.json"; done

clean:
	echo "Cleaning up..."
	rm -rf $(out-dir)/*
