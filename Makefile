APPLICATIONS_DIR ?= /Applications
export APPLICATIONS_DIR MPV_APP_BUNDLE_ALT_ICON

.PHONY: install
install: launcher.c Info.plist document.icns
	@set -eu; \
	: "$${APPLICATIONS_DIR:?Set APPLICATIONS_DIR to an installation directory}"; \
	icon=$${MPV_APP_BUNDLE_ALT_ICON:-icon.icns}; \
	mpv=$$(command -v mpv) || { echo "Install mpv with Homebrew first." >&2; exit 1; }; \
	case "$$mpv" in /*) ;; *) mpv="$$PWD/$$mpv" ;; esac; \
	if [ ! -f "$$icon" ]; then echo "Icon file not found: $$icon" >&2; exit 1; fi; \
	destination="$$APPLICATIONS_DIR/mpv.app"; \
	if [ -e "$$destination" ] || [ -L "$$destination" ]; then \
		echo "$$destination already exists." >&2; exit 1; \
	fi; \
	stage=$$(mktemp -d "$$APPLICATIONS_DIR/.mpv-install.XXXXXX"); \
	trap 'rm -rf "$$stage"' EXIT; \
	trap 'exit 1' HUP INT TERM; \
	bundle="$$stage/mpv.app"; \
	contents="$$bundle/Contents"; \
	mkdir -p "$$contents/MacOS" "$$contents/Resources"; \
	$(CC) $(CPPFLAGS) $(CFLAGS) launcher.c $(LDFLAGS) -o "$$contents/MacOS/mpv-wrapper"; \
	test -x "$$contents/MacOS/mpv-wrapper"; \
	ln -s "$$mpv" "$$contents/MacOS/mpv-formula"; \
	cp Info.plist "$$contents/Info.plist"; \
	cp "$$icon" "$$contents/Resources/icon.icns"; \
	cp document.icns "$$contents/Resources/"; \
	plutil -lint -s "$$contents/Info.plist"; \
	mv -n "$$bundle" "$$APPLICATIONS_DIR/"; \
	if [ -d "$$bundle" ]; then echo "$$destination already exists." >&2; exit 1; fi; \
	echo "Installed $$destination"
