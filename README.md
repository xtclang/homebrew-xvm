# Homebrew support for Ecstasy

This is a public repository for the tools, utilities, and libraries that
provide [Homebrew](https://brew.sh/) support for Ecstasy.

## Status:

* Supported on macOS and Linux (via Homebrew/Linuxbrew)
* Requires a brew tap for xtclang/xvm

## Instructions

To install the latest XDK release, run:

    brew install xtclang/xvm/xdk

Or, for the latest snapshot, built from the master branch:

    brew install xtclang/xvm/xdk-latest

Installing by the full name, with `xtclang/xvm/`, also adds the tap.

To update an installed XDK, run:

    brew update
    brew upgrade xdk          # or: brew upgrade xdk-latest

### Trusting the tap

Since Homebrew 6, a formula from a third-party tap such as this one is loaded only when it is trusted, so
`brew tap xtclang/xvm` followed by `brew install xdk` is refused with "Refusing to load formula ... from untrusted
tap". There are three ways to trust it:

- Install by the full name, as above. That trusts the formula installed, and nothing else in the tap.
- Trust one formula, then use its short name: `brew trust --formula xtclang/xvm/xdk-latest`, then
  `brew install xdk-latest`.
- Trust every formula in this tap: `brew trust xtclang/xvm`.

Once a formula is installed, `brew upgrade` and `brew reinstall` work with its short name.

### `xdk` and `xdk-latest` conflict

Both formulae install the same command, `xtc`, into Homebrew's `bin` directory (and its deprecated aliases `xcc` and
`xec`, while the XDK still ships them), so only one of them can be installed at a time: with both, the second one's
commands would replace the first one's. Each formula
therefore declares the other with `conflicts_with`, and Homebrew refuses to install one while the other is
installed:

    Error: xtclang/xvm/xdk-latest: Cannot install xtclang/xvm/xdk-latest because conflicting formulae are installed.

To switch between the release and the snapshot, uninstall the one you have first:

    brew uninstall xdk
    brew install xtclang/xvm/xdk-latest

## License

The license for source code is Apache 2.0, unless explicitly noted. We chose Apache 2.0 for its
compatibility with almost every reasonable use, and its compatibility with almost every license,
reasonable or otherwise.

The license for documentation (including any the embedded markdown API documentation and/or
derivative forms thereof) is Creative Commons CC-BY-4.0, unless explicitly noted.

All content of the project not covered by the above terms is probably an accident that we need to be
made aware of, and remains (c) The Ecstasy Project, all rights reserved.
