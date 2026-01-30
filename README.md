# cheat-fish 🐟

A Fish shell plugin for browsing [cheat.sh](https://cheat.sh) - a community-driven cheat sheet repository covering 2400+ topics.

## Features

- 🚀 **Interactive browsing** with fzf preview
- ⚡ **Fast autocompletions** with smart caching (24h)
- 🔍 **2400+ topics** including programming languages, CLI tools, and RFCs
- 📦 **Lightweight** - just Fish functions, no external dependencies except curl
- 🎨 **Clean output** - plain text mode for better terminal display

## Installation

### Using [Fisher](https://github.com/jorgebucaran/fisher)

```fish
fisher install nard/cheat-fish
```

### Using [Oh My Fish](https://github.com/oh-my-fish/oh-my-fish)

```fish
omf install cheat-fish
```

### Manual Installation

Clone this repository and add to your Fish config:

```fish
git clone https://github.com/nard/cheat-fish ~/.config/fish/cheat-fish
ln -s ~/.config/fish/cheat-fish/functions/cheat.fish ~/.config/fish/functions/
ln -s ~/.config/fish/cheat-fish/completions/cheat.fish ~/.config/fish/completions/
ln -s ~/.config/fish/cheat-fish/conf.d/cheat.fish ~/.config/fish/conf.d/
```

## Requirements

- **curl** (required) - for fetching cheat sheets
- **fzf** (optional) - for interactive mode only

## Usage

### Interactive Mode

Browse topics interactively with fzf (requires fzf):

```fish
cheat
```

Use arrow keys to navigate, type to search, and press Enter to view the selected cheat sheet.

### Direct Query

Get a cheat sheet for a specific topic:

```fish
cheat python
cheat git
cheat curl
```

### Multi-part Queries

Ask specific questions:

```fish
cheat python list
cheat git rebase
cheat docker compose
```

### RFC Documents

View RFC specifications:

```fish
cheat rfc/5209
```

## Autocompletion

Tab completion is powered by a cached list of all available topics from cheat.sh:

```fish
cheat py<TAB>        # Shows: python, pycharm, pytest, etc.
cheat docker<TAB>    # Shows: docker, docker-compose, dockerfile, etc.
```

The topic list is cached for 24 hours at `~/.cache/cheat-fish/topics` for fast completions.

## Examples

```fish
# Learn Python list comprehensions
cheat python list comprehension

# Git workflow
cheat git workflow

# Kubernetes commands
cheat kubectl

# Regular expressions
cheat regex

# Bash one-liners
cheat bash one liners
```

## Cache Management

The plugin automatically caches the topic list for better performance. To refresh the cache manually:

```fish
rm ~/.cache/cheat-fish/topics
```

The cache will be automatically rebuilt on the next tab completion.

## Configuration

All curl requests have a 5-10 second timeout to prevent hanging. You can modify timeouts by editing the function files if needed.

## Troubleshooting

**Slow completions**: The first completion after cache expiry fetches 2400+ topics and may take a few seconds. Subsequent completions use the cache and are instant.

**No completions**: Ensure curl is installed and you have internet connectivity. The plugin falls back to a static list of common topics if fetching fails.

**Interactive mode doesn't work**: Install fzf or use direct query mode instead.

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Credits

- [cheat.sh](https://cheat.sh) - The awesome cheat sheet service by Igor Chubin
- Inspired by the cheat.sh community and Fish shell's excellent completion system

## Related Projects

- [cheat.sh](https://github.com/chubin/cheat.sh) - The original cheat sheet service
- [cht.sh](https://github.com/chubin/cheat.sh) - Command-line client for cheat.sh
