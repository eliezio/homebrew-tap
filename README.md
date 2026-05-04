# eliezio/homebrew-tap

Personal Homebrew tap.

## Installation

```sh
brew install eliezio/homebrew-tap/lemonade
```

Or tap once and install by name:

```sh
brew tap eliezio/homebrew-tap
brew install lemonade
```

## Formulae

- **lemonade** — Remote utility tool (copy, paste, open browser) over TCP.
  Upstream: <https://github.com/lemonade-command/lemonade>

### Running lemonade as a background service

```sh
brew services start lemonade   # starts `lemonade server` on port 2489
brew services stop lemonade
```

Logs: `$(brew --prefix)/var/log/lemonade.log`
