#!/bin/sh
# Installs the formula as committed here and proves it: its own test, brew's audit and, on
# macOS, the service taking a card to done. It changes this machine's Homebrew and the
# berimbau config of $HOME, so it runs in CI only.
set -eu
[ "${CI:-}" = true ] || { echo "test.sh changes this machine; it runs in CI only" >&2; exit 2; }
cd "$(dirname "$0")"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1
formula=gmbarragam/tap/berimbau
# Homebrew/actions/setup-homebrew has tapped this checkout; test this formula and no other.
cmp Formula/berimbau.rb "$(brew --repository gmbarragam/tap)/Formula/berimbau.rb"
brew trust gmbarragam/tap 2>/dev/null || true # only newer Homebrews have it
brew audit --strict "$formula"
brew install "$formula"
brew test "$formula"
[ "$(uname -s)" = Darwin ] || exit 0

work=$(mktemp -d)
cd "$work"
git init -q .
git config user.name ci
git config user.email ci@example.invalid
git commit -q --allow-empty -m first
berimbau init --runner none >/dev/null
git add -A
git commit -q -m board
berimbau update --yes
brew services start "$formula"
trap 'brew services stop "$formula"' EXIT
berimbau add "a card for the service"
for _ in $(seq 60); do
  if berimbau status --done | grep -q "a card for the service"; then
    plutil -p "$HOME/Library/LaunchAgents/homebrew.mxcl.berimbau.plist"
    berimbau status --done
    exit 0
  fi
  sleep 2
done
echo "the service did not take the card to done" >&2
berimbau status || true
brew services info "$formula" || true
tail -50 "$(brew --prefix)/var/log/berimbau.log" || true
exit 1
