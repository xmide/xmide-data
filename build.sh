#!/bin/sh
# Builds the grammar of a language, <language>/grammar.wasm, as `tree-sitter build --wasm`
# would make it.
#
#   ./build.sh <language> [the folder of the sources of its grammar]
#
# The grammars are published on crates.io, but for that of dotenv, all under the MIT licence
# (<language>/LICENSE).
# The files here were built from these, unchanged:
#
#   toml  tree-sitter-toml-ng 0.7.0  SHA-256 of the crate:
#         e9adc2c898ae49730e857d75be403da3f92bb81d8e37a2f918a08dd10de5ebb1
#   json  tree-sitter-json 0.24.8
#         4d727acca406c0020cffc6cf35516764f36c8e3dc4408e5ebe2cb35a947ec471
#   yaml  tree-sitter-yaml 0.7.2
#         53c223db85f05e34794f065454843b0668ebc15d240ada63e2b5939f43ce7c97
#   xml   tree-sitter-xml 0.7.0, the grammar in its folder xml
#         e670041f591d994f54d597ddcd8f4ebc930e282c4c76a42268743b71f0c8b6b3
#   dotenv  tree-sitter-dotenv 1.1.4, https://github.com/pnx/tree-sitter-dotenv at the commit
#         a8c8c604a4a63f670199bd55c09cebb4b3f5a9b3
#
# `cargo info <crate>@<version>` puts the sources in cargo's registry, where they are looked
# for if no folder is given. For dotenv the folder has to be given: a checkout of that commit.
#
# It needs a clang that knows the wasm32 target (Apple's does) and the rust-lld that comes
# with Rust, called as the linker for WebAssembly, wasm-ld. The headers in include/ declare
# the few functions of the C library the grammars use, which the IDE gives them when they run.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
language=${1:-}
case $language in
toml) crate=tree-sitter-toml-ng-0.7.0 ;;
json) crate=tree-sitter-json-0.24.8 ;;
yaml) crate=tree-sitter-yaml-0.7.2 ;;
xml) crate=tree-sitter-xml-0.7.0 ;;
dotenv)
    crate=
    if [ -z "${2:-}" ]; then
        echo "build.sh dotenv needs the folder of the sources of its grammar" >&2
        exit 2
    fi
    ;;
*)
    echo "usage: build.sh toml|json|yaml|xml|dotenv [the folder of the sources of its grammar]" >&2
    exit 2
    ;;
esac
source=${2:-$(echo "${CARGO_HOME:-$HOME/.cargo}"/registry/src/*/"$crate")}/src
# A crate with several grammars has a folder for each.
if [ ! -d "$source" ]; then source=${source%/src}/$language/src; fi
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
# Not every grammar has a scanner of its own.
set -- "$source/parser.c"
if [ -f "$source/scanner.c" ]; then set -- "$@" "$source/scanner.c"; fi
PATH="$tools:$PATH" clang --target=wasm32-unknown-unknown -ffreestanding -nostdlib \
    -fPIC -shared -Os -fvisibility=hidden -fno-exceptions \
    -I "$here/include" -I "$source" \
    -Wl,--export="tree_sitter_$language" -Wl,--allow-undefined -Wl,--no-entry \
    -o "$here/$language/grammar.wasm" "$@"
