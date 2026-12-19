# xmide-data

The plugin of xmide for the languages data is written in. With it, their files are coloured:

- TOML: `Cargo.toml`, `.xmide/run.toml`, `xmide-plugin.toml` and any other `*.toml`, and
  `Cargo.lock`. The names of tables stand out from the keys of their values.

JSON, YAML and XML are to come.

It has no code: it is a manifest, and for each language a
[tree-sitter](https://tree-sitter.github.io) grammar and the query that says what to colour,
all in this folder and ready to use. Nothing has to be built.

## Install

In xmide, run **Plugins: Install from Folder...** from the command palette and choose this
folder. After a change, install it again.

While working on it, xmide can load the plugin from here instead. From `ide/`, this takes
every plugin whose repository is beside it, and **Plugins: Reload Plugins** takes a change:

```sh
XMIDE_PLUGINS_DIR=.. cargo run
```

## What is in it

- `xmide-plugin.toml`: the manifest.
- `queries/highlights.scm`: what to colour in TOML, and as what.
- `grammar/toml.wasm`: the grammar of TOML, the same file for every machine.
- `grammar/build.sh`: builds it again, for another version of the grammar. It says what it
  needs.

## The grammar of TOML

It is [tree-sitter-toml](https://github.com/tree-sitter-grammars/tree-sitter-toml) 0.7.0,
published on crates.io as `tree-sitter-toml-ng`, unchanged. It is under the MIT licence, in
`grammar/LICENSE`, as is the query it comes with, which the one here is based on.
