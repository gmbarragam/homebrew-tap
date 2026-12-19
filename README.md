# Homebrew tap for berimbau

[berimbau](https://github.com/gmbarragam/berimbau) sets the rhythm of a board of cards worked by coding agents.

```sh
brew install gmbarragam/tap/berimbau
brew services start berimbau      # runs every registered board, now and at login
```

macOS is experimental: CI installs berimbau on a Mac and its service takes a card to done with agents that only echo. Nobody has run a board of real agents on one yet.

The service finds programs in Homebrew's directories, the system's and `~/.local/bin`. Its log is `$(brew --prefix)/var/log/berimbau.log`. Upgrade with `brew upgrade berimbau`, then `brew services restart berimbau`.

`update.py` points the formula at the latest release. A workflow runs it once a day and opens a pull request.
