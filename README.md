# xmide-data

The plugin of xmide for the languages data is written in. With it, their files are coloured:

- TOML: `Cargo.toml`, `.xmide/run.toml`, `xmide-plugin.toml` and any other `*.toml`, and
  `Cargo.lock`. The names of tables stand out from the keys of their values.
- JSON: `*.json`, `*.geojson` and `*.webmanifest`, and JSON with comments, `*.jsonc`. The keys
  stand out from the strings that are values. Comments are coloured in all of them.
- YAML: `*.yaml` and `*.yml`. The keys stand out from the values, and so do the names given
  to values (`&name`) and where they are used (`*name`).
- XML: `*.xml` and other files that are XML, as `*.svg`, `*.xsd`, `*.xsl` and `*.plist` (the
  list is in `xmide-plugin.toml`). The text between the tags has no colour.
- Env files: `.env`, `.env.*` (as `.env.example`) and `*.env`. The names stand out from the
  values, and so do the references to other names in them (`${NAME}`).

**Toggle Line Comment** (cmd-/) comments out and back in, in all of them but JSON, which has no
comments; `*.jsonc` has. **Toggle Block Comment** (shift-alt-a) does in XML and `*.jsonc`.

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
- A folder for each language, `toml`, `json`, `yaml`, `xml` and `dotenv`:
  - `grammar.wasm`: the grammar, the same file for every machine;
  - `highlights.scm`: what to colour, and as what;
  - `LICENSE`: the licence of the grammar, and of the query it comes with.
- `build.sh`: builds a grammar again, for another version of it. It says what it needs.

## The grammars

All are used unchanged, under the MIT licence, and all but the last are published on
crates.io. Each query here is based on the one that comes with its grammar.

- TOML: [tree-sitter-toml](https://github.com/tree-sitter-grammars/tree-sitter-toml) 0.7.0,
  the crate `tree-sitter-toml-ng`.
- JSON: [tree-sitter-json](https://github.com/tree-sitter/tree-sitter-json) 0.24.8.
- YAML: [tree-sitter-yaml](https://github.com/tree-sitter-grammars/tree-sitter-yaml) 0.7.2.
- XML: [tree-sitter-xml](https://github.com/tree-sitter-grammars/tree-sitter-xml) 0.7.0.
- Env files: [tree-sitter-dotenv](https://github.com/pnx/tree-sitter-dotenv) 1.1.4.
