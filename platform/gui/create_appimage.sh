#!/bin/sh
set -e
cd "$(dirname "$0")"

BIN=sharpvox-gui
APPDIR=AppDir
OUT=SharpVox-x86_64.AppImage

if [ ! -f "$BIN" ]; then
	echo "build $BIN first (make)" >&2
	exit 1
fi

if [ ! -f appimagetool ]; then
	wget -q https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage -O appimagetool
fi
chmod +x appimagetool

rm -rf "$APPDIR"
mkdir -p "$APPDIR/usr/bin" "$APPDIR/usr/lib" "$APPDIR/usr/share/icons/hicolor/256x256/apps"

cp "$BIN" "$APPDIR/usr/bin/"
cp -r assets "$APPDIR/usr/bin/assets"
cp sharpvox.desktop "$APPDIR/"
cp icon.png "$APPDIR/sharpvox.png"
cp icon.png "$APPDIR/usr/share/icons/hicolor/256x256/apps/sharpvox.png"
cp AppRun "$APPDIR/"
mkdir -p "$APPDIR/usr/share/licenses/sharpvox"
cp licenses/* "$APPDIR/usr/share/licenses/sharpvox/"
chmod +x "$APPDIR/AppRun"

ldd "$APPDIR/usr/bin/$BIN" | awk '/=>/ { print $3 }' | while read -r lib; do
	[ -f "$lib" ] || continue
	case "$(basename "$lib")" in
	libc.so.*|libm.so.*|libdl.so.*|libpthread.so.*|librt.so.*|ld-linux*|libGL.so.*|libEGL.so.*|libGLX.so.*|libGLdispatch.so.*|libdrm.so.*|libgbm.so.*)
		continue
		;;
	esac
	cp "$lib" "$APPDIR/usr/lib/"
done

strip "$APPDIR/usr/bin/$BIN"
strip "$APPDIR/usr/lib/"* 2>/dev/null || true

ARCH=x86_64
export ARCH
APPIMAGE_EXTRACT_AND_RUN=1 ./appimagetool "$APPDIR" "$OUT"
