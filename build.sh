#!/usr/bin/env bash
set -euo pipefail
src=$(realpath "$1")
out=$(realpath "$2")
CC=$(realpath -s "$(command -v "$3")")
AR=$(realpath -s "$(command -v "$4")")
export CC AR
shift 4
export CFLAGS="$* -fPIC"
cd "$BUCK_SCRATCH_PATH"
mkdir -p "$out"/{include,lib}

"$src/configure" --prefix="$PWD/install" --disable-dependency-tracking \
    --enable-static --enable-shared --with-pic
make -j4
make install
cp -R install/include/. "$out/include/"
cp -L install/lib/libsodium.{a,so.26} "$out/lib/"
