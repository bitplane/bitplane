.PHONY: test

test: index.html
	open index.html

index.html: README.md
	cat README.md | markdown > index.html
