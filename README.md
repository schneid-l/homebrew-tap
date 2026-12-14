# schneid-l/homebrew-tap

```bash
brew install --cask schneid-l/tap/trame
brew upgrade --cask trame
```

Release DMGs are attached to this repo's releases (`trame-v<version>`) by the
`apple` workflow of the (private) app repository, which then dispatches
`bump-cask` to update `Casks/trame.rb`.
