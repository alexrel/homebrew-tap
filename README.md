# alexrel/tap

Homebrew tap for [MacAmp](https://github.com/alexrel/macamp), Winamp 2.95 for the Mac.

```bash
brew trust --cask alexrel/tap/macamp
brew install --cask alexrel/tap/macamp
```

Homebrew loads casks from taps outside its own only after `brew trust`.

MacAmp is not signed with an Apple Developer ID, so it isn't in the official Homebrew casks. On first launch, open
System Settings ▸ Privacy & Security and click **Open Anyway**. After that MacAmp updates itself.
