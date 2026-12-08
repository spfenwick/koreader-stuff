# Releasing the plugins

Each plugin published here (currently `knuthplass`) has its own version
(`version` in its `_meta.lua`) and its own releases, tagged
`<plugin>-vX.Y.Z`. Installed copies update themselves from GitHub with the
shared updater (`shared/updatecore.lua`): once a day when online
(off / notify / install, set in the plugin's menu), or on "Check for
updates".

## Publishing a release

1. Set `version` in the plugin's `_meta.lua` (semantic versioning: the
   updater only installs a higher version).
2. Commit and push to main. That's all: on every push to main, the workflow
   releases each plugin whose version has no `<plugin>-v<version>` tag yet,
   and creates the tag. (Pushes that don't change a version release
   nothing.)

Instead, a release can also be started by pushing a tag
`<plugin>-v<version>` (e.g. `knuthplass-v0.6.0`) that matches `_meta.lua`,
or from Actions → "Release plugin" → Run workflow on main, choosing the
plugin (this creates the tag). A plugin is released automatically only if
it's in the workflow's `releasable` list (currently `knuthplass`).

The workflow (`.github/workflows/release.yml`) checks the tag matches
`_meta.lua`, runs the tests (`scripts/test.sh`), zips `<plugin>.koplugin`,
publishes it with a `plugin.json` (version, URL, SHA-256) on the versioned
release, and then copies `plugin.json` to the plugin's rolling release, named
after the plugin (`releases/download/<plugin>/plugin.json`). The updater only
reads that file, so a release is visible to devices only once its zip is up.

Knuth–Plass releases up to 0.5.1 were tagged `vX.Y.Z`. Its rolling release
(`knuthplass`) didn't change, so copies installed from those keep updating.

## The shared updater

`shared/updatecore.lua` is the canonical copy. Each plugin that uses it
carries an identical copy under its own module name
(`knuthplass_updatecore.lua`): plugins share Lua's module cache, so with one
name, whichever plugin loaded first would supply the updater for all of them,
perhaps an older one. After changing it, run `scripts/sync-updatecore.sh`;
`tests/test_updatecore.lua` fails while a copy differs. A change to the
updater is released with each plugin's next release.
