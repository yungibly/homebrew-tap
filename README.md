# homebrew-tap

Homebrew formulae for [yungibly](https://github.com/yungibly)'s tools.

```sh
brew tap yungibly/tap
brew install cubby
```

Or in one step: `brew install yungibly/tap/cubby`.

## Tools

| Formula | What it does |
| --- | --- |
| [`cubby`](https://github.com/yungibly/cubby) | Keeps copies of your dotfiles in a store that mirrors your home directory. |
| [`clibrightness`](https://github.com/yungibly/clibrightness) | Controls ASUS PA249CGV brightness over native USB-C on Apple Silicon macOS. |
| [`dawbox`](https://github.com/yungibly/dawbox) | Audition a specific VST3 build or test it from scripts on macOS and Linux. |
| [`fastshot`](https://github.com/yungibly/fastshot) | Lets coding agents look at web pages with one fast command. Linux. |
| [`feather`](https://github.com/yungibly/feather) | Runs screenshots, scripts and tests in headless Chromium. |
| [`frond`](https://github.com/yungibly/frond) | Terminal reader for old books that opens on a few lines written on this day. |
| [`fzr`](https://github.com/yungibly/fzr) | Fuzzy finder that works like fzf, only faster. |
| [`limn`](https://github.com/yungibly/limn) | Generates animated shaders in the terminal and exports images, editable recipes and WebGL shaders. |
| [`lsa`](https://github.com/yungibly/lsa) | ls, augmented: colors, icons, and inline image thumbnails. |
| [`mote`](https://github.com/yungibly/mote) | A terminal pet that reads the news with you, with local weather and an offline world clock. |
| [`peruse`](https://github.com/yungibly/peruse) | Reads ebooks, PDFs and comics in the terminal and remembers your place. |
| [`pica`](https://github.com/yungibly/pica) | Small terminal text editor in the nano and micro family, with Markdown rendered as you write. |
| [`sshound`](https://github.com/yungibly/sshound) | Plays audio files from a remote shell through the speakers of the machine you ssh'd in from. |
| [`tuipeek`](https://github.com/yungibly/tuipeek) | Eyes and hands for coding agents that build terminal apps. |

Dawbox ships native [binaries and source](https://github.com/yungibly/dawbox/releases)
for Apple Silicon and Intel Macs, and Arm64 and x86-64 Linux.
Run `brew install yungibly/tap/dawbox` and open the window with `dawbox gui`.
The CLI runs headlessly. The Linux window needs [desktop libraries](https://github.com/yungibly/dawbox#get-started).
To upgrade from the source candidate, quit Dawbox and run `brew update` followed by `brew upgrade dawbox`.
Quit the app before `brew uninstall dawbox`. Uninstalling deletes the default
private plugin copies. Keep the original builds and scenarios elsewhere.

Install Feather with `brew install yungibly/tap/feather`. Run `feather guide` for examples.

Install mote with `brew install yungibly/tap/mote` on macOS or Linux. Run `mote` and press Space to warm the egg.

Install peruse on macOS or Linux with `brew install yungibly/tap/peruse`. Try the included story with `peruse --demo`.

Install pica with `brew install yungibly/tap/pica`.

Install limn with `brew install yungibly/tap/limn`. Run `limn`, press Space to pause, then press `s` to save a PNG or `j` to save an editable recipe.

Install lsa with `brew install yungibly/tap/lsa`.

Install frond with `brew install yungibly/tap/frond`.

Install fastshot with `brew install yungibly/tap/fastshot` (Linux only for now).

Install fzr with `brew install yungibly/tap/fzr`.

Install clibrightness with `brew install yungibly/tap/clibrightness` (macOS Tahoe
or later, Apple Silicon).

Install sshound with `brew install yungibly/tap/sshound`, on both the machine
with the audio files and the one you listen on.

Install tuipeek with `brew install yungibly/tap/tuipeek`.

Each formula is written and updated by its own project's release workflow when a
version is tagged, so the files in `Formula/` are never edited by hand.
