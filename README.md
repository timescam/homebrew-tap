# Homebrew Tap

> A collection of Homebrew formulae without official Homebrew support.

Unless otherwise specified, all formulae are automatically updated w/ daily GitHub Actions.

## How to Install

Add this tap to your Homebrew:

```sh
brew tap timescam/tap
```

Then install the formula:

```sh
brew install timescam/tap/{formula}
```

Or install the cask:

```sh
brew install --cask timescam/tap/{cask}
```

## Available Packages

| Formula | Description |
| ------- | ----------- |
| `aircard` | Apple Wallet card skinner for iOS 18+<br />https://github.com/mak5er/AirCard |
| `atoll` | Dynamic Island utility<br />https://github.com/Ebullioscopic/Atoll |
| `craft-anything` | Study websites, apps and games, then rebuild them with AI. Puts `craft-anything-cli` on PATH.<br />https://github.com/storytold/craft-anything |
| `fx-steam-launcher` | Valve ARM64 SteamOS in a lightweight VM on Apple Silicon<br />https://github.com/fxgl/steamac |
| `pay-respects` | Command suggestions, command-not-found and thefuck replacement written in Rust<br />https://codeberg.org/iff/pay-respects |
| `localsend-go` | CLI for localsend implemented in Go<br />https://github.com/meowrain/localsend-go |
| `plexo` | Download manager that uses multiple connections in parallel<br />https://github.com/anmolkapil/plexo |
| `rayburst` | Modern Tauri-based download manager for macOS.<br />https://github.com/AnInsomniacy/rayburst |
| `pokeget` | A better rust version of pokeget.<br />https://github.com/talwat/pokeget-rs |
| `zagi` | A better git for z.<br />https://github.com/mattzcarey/zagi |
| `gopeed-web` | A modern download manager that supports all platforms. Built with Golang and Flutter.<br />https://github.com/GopeedLab/gopeed |
| `keykey` | Cantonese-first Traditional Chinese input method for macOS<br />https://github.com/keithligh/KeyKeyMac |
| `spotatui` | A fully standalone Spotify client for the terminal. Native streaming included, no daemon required.<br />https://github.com/LargeModGames/spotatui |
| `supercmd@1` | Open-source SuperCmd 1.x launcher (official tap tracks non-free 2.x)<br />https://github.com/SuperCmdLabs/SuperCmd |
| `music-lyric-app` | NetEase Cloud and QQ Music lyrics tool<br />https://github.com/jitwxs/163MusicLyrics |

### Not tracked by daily GitHub Actions

| Formula                        | Version    | Description                                                                                                                                                      |
| ------------------------------ | ---------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `peaclock`                     | `HEAD`     | A responsive and customizable clock, timer, and stopwatch for the terminal.<br />https://github.com/octobanana/peaclock                                          |
| `pam-watchid`                  | `HEAD`     | PAM module for Apple Watch and Touch ID authentication<br />https://github.com/mostpinkest/pam-watchid                                                           |
| `evangelion-clock-screensaver` | `1.1.2`    | A digital clock screensaver inspired by the graphical interfaces from Neon Genesis Evengelion.<br />https://github.com/Wandmalfarbe/evangelion-clock-screensaver |
| `dvdts`                        | `HEAD`     | Terminal screensaver similar to dvd bouncing logo; Uses the distro/OS name/custom text instead<br />https://github.com/ameyrk99/dvdts                            |
| `audacity@nightly`             | `nightly`  | Audacity nightly automated builds<br />https://www.audacityteam.org/beta/                                                                                        |
| `background-music@nightly`     | `nightly`  | Background Music nightly automated builds<br />https://github.com/kyleneideck/BackgroundMusic                                                                    |
| `aerospace@nightly`            | `nightly`  | I3-like tiling window manager (nightly build)<br />https://github.com/nikitabobko/AeroSpace                                                                      |
| `boring-notch@nightly`          | `nightly`  | Notch overlay: media, calendar, HUD (nightly build)<br />https://github.com/TheBoredTeam/boring.notch                                                            |

#### Enabling `pam-watchid`

The formula only builds and installs the module; it never touches your PAM
stack. Run:

```sh
brew install --HEAD timescam/tap/pam-watchid
```

Then add the line it prints in its caveats to `/etc/pam.d/sudo_local` on macOS
14 and later, or to `/etc/pam.d/sudo` on macOS 13 and earlier:

```text
auth    sufficient    /opt/homebrew/opt/pam-watchid/lib/pam/pam_watchid.so
```

Keep every existing `auth` line and test in a second terminal before closing
the one you edited from: a broken PAM stack stops `sudo` working.

Do not move this module above `pam_tid.so`. Under `sudo` it reaches Local
Authentication as uid 0, which has no enrolled fingerprints, so it can only
offer the Watch. Apple's module passes the target user's uid, so Touch ID
keeps working while this stays the fallback. Useful mainly on Macs with no
Touch ID sensor, where the alternative is typing a password.

See https://github.com/mostpinkest/pam-watchid/issues/9 for the coreauthd
trace.

### Deprecated

| Formula          | Description                                                                                        |
| ---------------- | -------------------------------------------------------------------------------------------------- |
| `theboringnotch` | Use the official tap: `brew install --cask TheBoredTeam/boring-notch/boring-notch --no-quarantine` |
| `raycast@beta`   | v2 is no longer in beta; use the official tap: `brew install --cask raycast`                         |
| `koharu`         | Now in Homebrew Cask: `brew install --cask koharu`                                                  |
| `motrix-next`    | Renamed upstream to Rayburst: `brew install --cask timescam/tap/rayburst`. Uninstall first; settings, tasks and history are not imported |
| `musicbrainz-picard@3` | Deprecated; use the official cask: `brew install --cask musicbrainz-picard` |
| `imfile`         | No longer provided here; install from the upstream releases page: https://github.com/imfile-io/imfile-desktop/releases |
