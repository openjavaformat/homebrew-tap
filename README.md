# Homebrew tap for open-java-format

The native binary of the latest [open-java-format](https://github.com/openjavaformat/open-java-format) release,
for macOS on Apple silicon and Intel and for Linux on x86-64 and AArch64. It needs no JDK.

```sh
brew install openjavaformat/tap/open-java-format
open-java-format --version
```

The formula downloads the binary from the release page and checks it against the release's
`checksums_sha256.txt`. The Linux binaries need glibc 2.34 or later; on Windows, install it in WSL.

`brew upgrade` takes each new release. A new minor version can change the output (see
[Versions](https://openjavaformat.dev/about/#versions)); `brew pin open-java-format` holds the installed one.

It is a formula rather than a cask: Homebrew downloads a formula with `curl`, so the binary gets no quarantine
flag, which matters because the macOS binaries are not notarized.

## How it keeps up

[Follow open-java-format releases](.github/workflows/follow-releases.yml) runs once an hour. When a new release is
out, it writes the new version and checksums into the formula and opens a pull request, which is merged by itself
once [Tests](.github/workflows/tests.yml) has installed and tested the formula on all four platforms.

A pull request is merged by itself once abashev has commented `approve` on it and `build` passes,
[as in the docs repository](https://github.com/openjavaformat/docs#merging-pull-requests).
