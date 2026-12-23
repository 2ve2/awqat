# Repository guidance

Awqat is a Noctalia plugin (`2ve2/awqat`) for prayer times. This repository is a
Noctalia plugin source: one plugin directory plus `catalog.toml`.

## Layout

- `awqat/`: the plugin, shipped as-is.
  - `plugin.toml`: manifest, settings schema, and entries (`core` service,
    `bar` widget, `panel`, `desktop` widget).
  - `service.luau`: resolves the location, fetches and caches times from
    AlAdhan, publishes `awqat.data` state, and sends reminders.
  - `widget.luau`, `panel.luau`, `desktop.luau`: UI entries; they only read
    the published state.
  - `lib/calendar.luau`: pure parsing of AlAdhan responses. `lib/common.luau`:
    names, next-prayer lookup, formatting. `lib/view.luau`: shared `ui.*` blocks.
  - `translations/en.json`, `ar.json`: every user-facing string and setting label.
- `catalog.toml`: store index; must match `awqat/plugin.toml`.
- `docs/`: README screenshots. `tests/`: Luau unit tests and the catalog check.

## Commands

Run inside `nix develop` (direnv loads it):

- `just check`: type-check (`luau-lsp`), unit tests, `noctalia plugins lint`,
  catalog sync, and `stylua --check`. Run it before every commit.
- `just fmt`: format with `stylua`.
- Local testing: `~/.local/share/noctalia/plugins/awqat` links to `awqat/`;
  `.luau` edits hot-reload, manifest edits need
  `noctalia msg plugins disable 2ve2/awqat` then `enable`. Logs are in
  `~/.cache/noctalia/noctalia.log`.

## Rules

- Keep `plugin_api = 26` so the plugin runs on Noctalia v5.0.1 (API 3–30) and
  on current releases. Check each API against the v5.0.1 docs before using it.
- Use only palette roles that exist in both v5.0.1 and current Noctalia:
  `primary`, `on_surface`, `on_surface_variant`, `surface`, `error`, `hover`
  (with `/alpha` suffixes). `surface_variant` and `outline` were renamed later.
- Panel height is fixed in the manifest and cannot change per language. Arabic
  lines are taller than English, and `ui.label` ignores `height`, so every
  panel line goes through `view.line(height, props)` (a fixed-height box) and
  rows set `height`. Size those boxes for Arabic, then check the panel in both
  languages (`[shell] lang = "ar"` in Noctalia's state `settings.toml`).
- When toggling plugins for tests, wait a few seconds after
  `noctalia msg config-reload` before `plugins disable`: disabling a plugin
  whose widget is on the bar during a reload crashed Noctalia v5.0.1.
- Script callbacks have a CPU budget. Fetch one month per request, never a
  whole year, and keep cache files per month.
- Arm the retry delay before each request so a failing callback cannot loop.
- Code, comments, manifest text, and README prose in English; user-facing text
  goes through `noctalia.tr` with keys in both translation files.
- On a release, bump `version` in `plugin.toml` and `catalog.toml` together.
- Use conventional commits (`feat:`, `fix:`, `docs:`, `chore:`).
