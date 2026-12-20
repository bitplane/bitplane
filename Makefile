.PHONY: test

test: index.html
	open index.html

index.html: README.md
	cat README.md | markdown > index.html

# Render at 4x for smooth edges on the profile. Requires Pillow and pillow-wmf.
icons/pillow-wmf.png: icons/pillow-wmf.wmf
	python3 -c 'import pillow_wmf; from PIL import Image; im = Image.open("$<"); im.load(size=(1024, 1024)); im.resize((256, 256), Image.Resampling.LANCZOS).save("$@")'
