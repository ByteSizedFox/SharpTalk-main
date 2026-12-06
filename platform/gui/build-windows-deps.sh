#!/bin/sh
set -e
cd "$(dirname "$0")"

GLFW_VERSION=${GLFW_VERSION:-3.4}
FREETYPE_VERSION=${FREETYPE_VERSION:-2.13.3}
WIN_DEPS=${WIN_DEPS:-build/win-deps}

CC=x86_64-w64-mingw32-gcc
CXX=x86_64-w64-mingw32-g++
WINDRES=x86_64-w64-mingw32-windres

command -v "$CC" >/dev/null || { echo "install mingw-w64" >&2; exit 1; }

SRC=build/win-deps-src
PREFIX="$(pwd)/$WIN_DEPS"
FT_TAG=VER-$(echo "$FREETYPE_VERSION" | tr . -)
FT_DIR="$SRC/freetype-$FT_TAG"

mkdir -p "$SRC"

if [ ! -f "$SRC/glfw-$GLFW_VERSION/CMakeLists.txt" ]; then
	wget -q "https://github.com/glfw/glfw/archive/refs/tags/$GLFW_VERSION.tar.gz" -O "$SRC/glfw.tar.gz"
	tar xf "$SRC/glfw.tar.gz" -C "$SRC"
fi
if [ ! -f "$FT_DIR/CMakeLists.txt" ]; then
	wget -q "https://github.com/freetype/freetype/archive/refs/tags/$FT_TAG.tar.gz" -O "$SRC/freetype.tar.gz"
	tar xf "$SRC/freetype.tar.gz" -C "$SRC"
fi

cmake -S "$SRC/glfw-$GLFW_VERSION" -B "$SRC/build-glfw" \
	-DCMAKE_SYSTEM_NAME=Windows -DCMAKE_SYSTEM_PROCESSOR=x86_64 \
	-DCMAKE_C_COMPILER="$CC" -DCMAKE_CXX_COMPILER="$CXX" \
	-DCMAKE_RC_COMPILER="$WINDRES" \
	-DCMAKE_INSTALL_PREFIX="$PREFIX" -DCMAKE_BUILD_TYPE=Release \
	-DBUILD_SHARED_LIBS=OFF \
	-DGLFW_BUILD_EXAMPLES=OFF -DGLFW_BUILD_TESTS=OFF -DGLFW_BUILD_DOCS=OFF
cmake --build "$SRC/build-glfw" -j"$(nproc)"
cmake --install "$SRC/build-glfw"

cmake -S "$FT_DIR" -B "$SRC/build-freetype" \
	-DCMAKE_SYSTEM_NAME=Windows -DCMAKE_SYSTEM_PROCESSOR=x86_64 \
	-DCMAKE_C_COMPILER="$CC" -DCMAKE_CXX_COMPILER="$CXX" \
	-DCMAKE_RC_COMPILER="$WINDRES" \
	-DCMAKE_INSTALL_PREFIX="$PREFIX" -DCMAKE_BUILD_TYPE=Release \
	-DBUILD_SHARED_LIBS=OFF \
	-DFT_DISABLE_ZLIB=TRUE -DFT_DISABLE_BZIP2=TRUE -DFT_DISABLE_PNG=TRUE \
	-DFT_DISABLE_HARFBUZZ=TRUE -DFT_DISABLE_BROTLI=TRUE
cmake --build "$SRC/build-freetype" -j"$(nproc)"
cmake --install "$SRC/build-freetype"
