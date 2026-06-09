# kcmt Homebrew Tap

This repository hosts the Homebrew tap for `kcmt`, the Rust CLI for generating
conventional commits.

## Install

```sh
brew tap djh00t/kcmt-homebrew
brew install kcmt
```

## Formula

- `Formula/kcmt.rb`

The formula builds the Rust CLI from the tagged release source archive published
by `djh00t/kcmt`.

## Release flow

The source repository publishes semver-tagged Rust releases as `vX.Y.Z`.
After each release, the release checksum should be copied into
`Formula/kcmt.rb` before the tap is published or refreshed.
