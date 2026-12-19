#!/bin/sh
# Builds toml.wasm, the grammar, as `tree-sitter build --wasm` would make it.
#
#   grammar/build.sh [the folder of the sources of tree-sitter-toml-ng]
#
# The file here was built from tree-sitter-toml-ng 0.7.0 (MIT, see LICENSE), as it is on
# crates.io: the crate with the SHA-256
# e9adc2c898ae49730e857d75be403da3f92bb81d8e37a2f918a08dd10de5ebb1. `cargo info
# tree-sitter-toml-ng@0.7.0` puts its sources in cargo's registry, where they are looked for
# if no folder is given.
#
# It needs a clang that knows the wasm32 target (Apple's does) and the rust-lld that comes
# with Rust, called as the linker for WebAssembly, wasm-ld.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
source=${1:-$(echo "${CARGO_HOME:-$HOME/.cargo}"/registry/src/*/tree-sitter-toml-ng-0.7.0)}
tools=$(mktemp -d)
trap 'rm -rf "$tools"' EXIT
host=$(rustc -vV | sed -n 's/^host: //p')
sysroot=$(rustc --print sysroot)
# The linker may need the LLVM library of Rust, which it does not find by itself.
cat >"$tools/wasm-ld" <<END
#!/bin/sh
export DYLD_LIBRARY_PATH="$sysroot/lib" LD_LIBRARY_PATH="$sysroot/lib"
exec "$sysroot/lib/rustlib/$host/bin/rust-lld" -flavor wasm "\$@"
END
chmod +x "$tools/wasm-ld"
PATH="$tools:$PATH" clang --target=wasm32-unknown-unknown -ffreestanding -nostdlib \
    -fPIC -shared -Os -fvisibility=hidden -fno-exceptions \
    -I "$here/include" -I "$source/src" \
    -Wl,--export=tree_sitter_toml -Wl,--allow-undefined -Wl,--no-entry \
    -o "$here/toml.wasm" "$source/src/parser.c" "$source/src/scanner.c"
