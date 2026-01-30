# Initialize cheat-fish plugin
# This file is sourced automatically when Fish starts

# Ensure cache directory exists
set -l cache_dir "$HOME/.cache/cheat-fish"
if not test -d "$cache_dir"
    mkdir -p "$cache_dir"
end
