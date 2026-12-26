# AGENTS.md

Homebrew tap for the four CLIs in [jessegoodier/kutils](https://github.com/jessegoodier/kutils), with one formula per tool in `Formula/`. The tap's name is `jessegoodier/kutils`, without `homebrew-`.

## Formulas are updated by a release job

The Release workflow in kutils rewrites the download URLs and checksums with `sed` and pushes straight to `main`.

- Don't bump versions, URLs or checksums by hand. Start a release in kutils instead.
- Keep the layout the job depends on: four `url` lines with the version written out, and a platform marker such as `# darwin_arm64` after each `sha256`.
- Don't add a `version` line. `brew audit` rejects it, because Homebrew reads the version from the URL.
- To change that layout, update `release.yml` in kutils first. Otherwise the next release fails or breaks installs.

## Checking a change

CI runs these on macOS and Linux, on both Intel/AMD and ARM, and `Tests OK` sums them up:

```sh
brew style jessegoodier/kutils
brew audit --strict --online --tap=jessegoodier/kutils
brew install --formula jessegoodier/kutils/kgc && brew test jessegoodier/kutils/kgc
```

These read the tapped copy, not your checkout. To test local edits, make them in `$(brew --repository jessegoodier/kutils)`.

## Adding a formula

Copy an existing one, including the platform markers and the `--version` test. The tool must already be in a kutils release and in the formula loop of its `release.yml`. CI finds new formulas by itself.
