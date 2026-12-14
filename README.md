# homebrew-monolab

Homebrew casks for the [MonoLab](https://alaska14.github.io/monolab/) Mac utilities.

```sh
brew tap alaska14/monolab
brew trust alaska14/monolab

brew install --cask chargewatts   # live charger wattage in the battery icon
brew install --cask brightkeys    # F5/F6 keyboard-backlight control back
brew install --cask foldawake     # clamshell mode without an external display
brew install --cask cleankeys     # silence the volume and brightness HUDs
```

Every cask installs the same universal binary published on the project's GitHub releases,
with the DMG's SHA-256 pinned here. All four apps are open source under MIT:
[github.com/alaska14](https://github.com/alaska14).

These builds are **not notarized by Apple yet**, so macOS asks for right-click → Open on
first launch. That is a Gatekeeper prompt, not a warning about the software; the source is
right there to read.

If you would rather support the work, the paid builds on
[Gumroad](https://monolabapps.gumroad.com/l/suite) are identical files — the four-app bundle
is $6.99.

## Updating

`livecheck` reads `https://alaska14.github.io/monolab/updates.json`, the same manifest the
apps use to check for their own updates, so the casks track releases automatically.

MIT © MonoLab
