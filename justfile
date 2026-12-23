# Noctalia plugin API type definitions, pinned to an official-plugins commit.
defs_rev := "0f2a361af7d3e9fc3f7c23215ac7df2cfbcf9196"
defs := ".cache/noctalia.d.luau"

default: check

# Run every check CI runs.
check: analyze test lint catalog fmt-check

# Download the type definitions that `analyze` loads.
defs:
    mkdir -p .cache
    test -s {{defs}} || curl -fsSL -o {{defs}} https://raw.githubusercontent.com/noctalia-dev/official-plugins/{{defs_rev}}/noctalia.d.luau

# Type-check and lint every Luau file.
analyze: defs
    luau-lsp analyze --platform standard --definitions=@noctalia={{defs}} awqat/*.luau awqat/lib/*.luau

# Unit tests for the pure helpers.
test:
    luau tests/calendar.test.luau

# Validate the manifest and translations with Noctalia's own parser.
lint:
    noctalia plugins lint ./awqat

# Check that catalog.toml matches awqat/plugin.toml.
catalog:
    python3 tests/catalog_check.py

fmt:
    stylua awqat tests

fmt-check:
    stylua --check awqat tests
