NAME=my-next-meeting

$(NAME).zip:
	@mkdir dist
	@cp -r schemas dist/
	@cp extension.js prefs.js util.js deps.js dist/
	@cp metadata.json dist/
	@(cd dist && zip ../$(NAME).zip -9r .)

pack: $(NAME).zip

install: $(NAME).zip
	gnome-extensions install --force $(NAME).zip

clean:
	@rm -rf dist $(NAME).zip