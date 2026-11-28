#!/bin/bash
set -e

applications=/Applications
app_name=mpv.app
icon=${MPV_APP_BUNDLE_ALT_ICON:-icon.icns}

if ! mpv_path=$(command -v mpv); then
	echo "Please install mpv with Homebrew and run this script again." >&2
	exit 1
fi

if [[ ! -f "$icon" ]]; then
	echo "Icon file not found: $icon" >&2
	exit 1
fi

stage=$(mktemp -d "$applications/.mpv-install.XXXXXX")
trap 'rm -rf "$stage"' EXIT
bundle="$stage/$app_name"
contents="$bundle/Contents"
mkdir -p "$contents/MacOS" "$contents/Resources"

cat <<EOL > "$contents/MacOS/mpv-wrapper"
#!/bin/bash

[ -d /opt/homebrew/bin ] && export PATH="$PATH:/opt/homebrew/bin"
[ -d /usr/local/bin ] && export PATH="$PATH:/usr/local/bin"

export MPVBUNDLE=true
exec $(printf '%q' "$mpv_path") --player-operation-mode=pseudo-gui "\$@"
EOL
chmod +x "$contents/MacOS/mpv-wrapper"

cp Info.plist "$contents/Info.plist"
cp "$icon" "$contents/Resources/icon.icns"
cp document.icns "$contents/Resources/"
plutil -lint -s "$contents/Info.plist"

mv -n "$bundle" "$applications/"
# macOS mv -n also returns success when it skips an existing bundle.
if [[ -d "$bundle" ]]; then
	echo "$applications/$app_name already exists. Please remove it and try again." >&2
	exit 1
fi

echo "Installed $applications/$app_name"
