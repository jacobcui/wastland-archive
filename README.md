<div align="center">

<img src="src/assets/logo-wordmark.png" alt="Wasteland Archive logo" width="440" />

**A private, offline-first media library for your own machine.**
Read magazines, PDFs and EPUBs · browse image folders · play any video · nothing leaves your disk.

[![Release](https://img.shields.io/github/v/release/jacobcui/wastland-archive?style=flat-square&color=orange&label=release)](https://github.com/jacobcui/wastland-archive/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/jacobcui/wastland-archive/total?style=flat-square&color=brightgreen&label=downloads)](https://github.com/jacobcui/wastland-archive/releases)
[![Stars](https://img.shields.io/github/stars/jacobcui/wastland-archive?style=flat-square&color=yellow&label=stars)](https://github.com/jacobcui/wastland-archive/stargazers)
[![Last commit](https://img.shields.io/github/last-commit/jacobcui/wastland-archive?style=flat-square&label=updated)](https://github.com/jacobcui/wastland-archive/commits/main)
[![License](https://img.shields.io/github/license/jacobcui/wastland-archive?style=flat-square&label=license)](#license)

**English** · [简体中文](langs/README.zh-CN.md)

[**Download for macOS / Windows**](https://github.com/jacobcui/wastland-archive/releases/latest) · [Quick start](#quick-start--web) · [Plugins](#plugins) · [FAQ](#faq)

</div>

**Version 1.4.0** · [Changelog](CHANGELOG.md)

**Wasteland Archive** is an offline-first, local reading terminal for magazines, PDFs, EPUB books, image folders and local media. The shell only opens the door: every collection is a plugin, and every plugin owns its own data.

> **Star the repo** ⭐ if a local-first library for your own files is useful to you — it is the main way other people discover it.

![Wasteland Archive home](docs/home-en.jpg)

<details>
<summary><b>More screenshots</b> — update dialog, readers, media and backgrounds</summary>

![Update dialog](docs/update-dialog.jpg)

</details>

## Why this exists

Cloud readers want your files uploaded and your account signed in. Desktop players want to own your library in a proprietary database. Wasteland Archive does neither:

|  | Wasteland Archive | Cloud readers (Calibre Cloud, Kindle) | Plain desktop players (VLC, Calibre) |
| --- | --- | --- | --- |
| **Your files stay put** | ✅ Source files never copied or uploaded | ❌ Uploaded to a third-party account | ✅ Local, but no unified shelf |
| **Unified shelf** | ✅ Magazines, PDF, EPUB, images, video, audio | ⚠️ Books only | ❌ One app per format |
| **Works offline** | ✅ Always, that is the point | ❌ Requires an account/network | ✅ |
| **Video that "just won't play"** | ✅ On-demand HLS transcode | ❌ | ⚠️ Needs manual setup |
| **Cost** | ✅ Free, MIT-licensed | ⚠️ Subscription / storage tiers | ✅ Free |

## Highlights

- **Offline-first.** Archives, PDFs, image folders and media live on this machine. Nothing is uploaded to a third-party cloud.
- **Plugin deck.** Five independent plugins: MKX magazine archive, PDF reader, EPUB reader, image browser and media player. Disabling a plugin never deletes its data.
- **Native desktop apps.** Double-clickable Electron apps for macOS (Apple Silicon + Intel) and Windows x64. No terminal, Node or separate server is required after installation.
- **Update checks.** On startup the app checks GitHub Releases in the background (cached for 6 hours); an update badge opens a download dialog, and ↻ next to the version forces a check. The dialog detects your system, selects the right installer, and downloads it in one click; native builds open the DMG/ZIP automatically.
- **On-demand media transcode.** Unsupported videos use an in-memory HLS session; ffmpeg runs only for the segments the player requests. Pausing stops further work, and stopping/closing releases the segments.
- **Wasteland screens.** Original cel-shaded / ink-outline backgrounds ship with the app. Users can upload their own backgrounds to `~/.wasteland_browser/bg_screens`.
- **Bilingual UI.** Switch between English and 简体中文 from the top bar. Language packs live in `src/i18n/locales`.

## Contents

- [Why this exists](#why-this-exists)
- [Highlights](#highlights)
- [Plugins](#plugins) — [MKX archive](#mkx-archive) · [PDF](#pdf-reader) · [EPUB](#epub-reader) · [Images](#image-browser) · [Media](#media)
- [Wasteland backgrounds](#wasteland-backgrounds)
- [Quick start — Web](#quick-start--web)
- [Native macOS app](#native-macos-app)
- [Windows portable app](#windows-portable-app)
- [Language packs](#language-packs)
- [Data locations](#data-locations)
- [Architecture](#architecture)
- [Browser support](#browser-support)
- [Project layout](#project-layout)
- [FAQ](#faq)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [Privacy](#privacy)
- [License](#license)

## Plugins

| Plugin | What it does | Storage |
| --- | --- | --- |
| **MKX Magazine Archive** | Sync the mkexue.com back-issue index, mirror issues, download and read offline with page turning, zoom, pan, spread and filmstrip modes. | Server `data/issues` + browser IndexedDB for reading progress |
| **PDF Reader** | Import local PDFs, reopen offline, remember the last page, continue or start over. | Browser IndexedDB `wasteland-browser/pdfs` |
| **EPUB Reader** | Import local EPUB books, render reflowable text with images and the book's own styles, navigate by chapter list, and resume the chapter plus scroll position. | Browser IndexedDB `wasteland-browser/epubs` |
| **Image Browser** | Manage multiple local image folders, sort by name/time, lightbox and keyboard paging. | IndexedDB directory handles / session folders |
| **Media** | Local video/audio playback, folder trees, playlists, shuffle/loop modes, audio visualizers, SRT/VTT subtitles, resumable playback positions and on-demand HLS transcoding. Source files stay in place; the library index is server-side and transcode segments stay in memory. | Server media index in `~/.wasteland_archive` / Application Support |

### MKX archive

Log in inside the MKX plugin only. The main menu never signs in for you. Passwords stay in the browser; the server only caches a token in `data/auth.json` (mode 0600).

Downloads are deliberately **serialized**: only one archive job runs at a time, and each job fetches one page at a time. Additional issues stay queued until the previous job finishes. The **↻** button beside Sync re-reads the local `data/issues` directory — useful after copying archives in from another machine.

### PDF reader

![PDF reader](docs/pdf-viewer.jpg)

Sample: [sample10.pdf](https://samplelib.com/pdf/sample10.pdf) from samplelib.com.

![Sample PDF](docs/sample-pdf.jpg)

### EPUB reader

Import a local `.epub` and read it offline. The parser is dependency-free: it unpacks
the OCF/ZIP container with the browser's own `DecompressionStream`, reads
`META-INF/container.xml` → OPF, and builds the spine and chapter list from either an
EPUB 3 navigation document or an EPUB 2 NCX.

- **Reflowable reading.** Chapters render in a sandboxed frame with the book's own CSS,
  images and fonts, so the layout follows the publisher's design instead of a bare text dump.
- **Chapter list.** The **目录 / Contents** drawer shows the full nested TOC; nested entries
  jump to their anchor inside the chapter.
- **Reading position.** The chapter and scroll offset are saved per book and offered back
  as **继续阅读 / Continue reading** or **从头开始 / Start over**.
- **Reading controls.** Paper / sepia / night page themes, narrow / standard / wide measure,
  independent text-size and zoom steps, and drag-to-pan when zoomed in.
- **Compatibility fixes.** Relative asset paths are rewritten to in-memory blob URLs so
  images and stylesheets resolve, and HTML named entities such as `&nbsp;` and `&mdash;`
  are converted to numeric entities — XML only defines `amp/lt/gt/quot/apos`, so those
  entities would otherwise abort the browser's XHTML parse.
- Search inside the book, DRM-protected books and fixed-layout/comic EPUBs are not supported.

Books live in this browser's IndexedDB (`wasteland-browser/epubs`) and are never uploaded
to a server. Deleting a book only removes it from the local shelf.

### Image browser

![Image browser](docs/image-browser.jpg)

### Media

![Media plugin introduction — sample video](docs/sample-mp4.jpg)

- **Play history.** The last eight played items are listed with progress; click one to continue from its saved position. A finished item starts from the beginning. The × button removes it from history without deleting the file.
- **Resume per file.** Switching tracks, leaving the plugin or restarting the app restores the last playback position; a finished file starts from the beginning.
- **File info.** INFO shows type, size and path with a copy button; set a folder root or file path once for the browser’s privacy-restricted paths.
- **Subtitles.** Folder videos auto-load a same-name `.srt` / `.vtt`; load one manually at any time, toggle with CC, and the overlay works in fullscreen.
- **Server-backed library.** Add an absolute directory path once — paste it or choose it from the native folder dialog; the server scans it and keeps the index, positions and subtitles in `~/.wasteland_archive` (native: Application Support). Switch browsers and the same library is there.
- **Non-destructive imports.** Source media stays in its original folder. No media copies into `data/` or IndexedDB.
- Native playback first. Large H.264/AAC MP4 files play directly; local transcoding is only for unsupported formats.
- On failure: local ffmpeg produces keyframe-aligned HLS segments only when HLS.js requests them; segments live in memory. H.264/AAC sources are remuxed without re-encoding, unless the source keyframes have broken timestamps; those are re-encoded on demand.
- The playlist can switch between **Folder level** (folders start collapsed; expand one to see its files) and **File level** (all files, folders expanded); the choice is remembered.
- Pausing stops segment loading; stopping/closing deletes the in-memory session. Returning reuses the saved playback position and creates a new on-demand session.
- Audio visualizers: waveform, spectrum bars, line spectrum, radial spectrum, particles and terrain.
- Fullscreen audio mode auto-hides all bars; move the pointer to fade in file info, progress, close and selector together.
- Built-in WASM fallback for smaller files when ffmpeg is unavailable.

Sample: [sample-15s.mp4](https://samplelib.com/mp4/sample-15s.mp4) from samplelib.com.

> **Upgrade note for 1.1.8.** The media library index moved from browser IndexedDB to the server. Old browser entries cannot be migrated automatically because browsers hide absolute paths. Click **添加目录路径** once and paste your media root (for example `/Volumes/MYBAK2/Movies`); the server scans it and the library is then shared by every browser.

![Media play history](docs/media-history.jpg)

<details>
<summary><b>More media screenshots</b> — folder picker, file info, subtitles</summary>

![Add media folder: path or picker](docs/folder-picker.jpg)

![Media file info and path](docs/media-info.jpg)

![Video subtitles](docs/media-subtitle.jpg)

</details>

### Particle visualizer

The particle field reacts to the live low / mid / high frequency bands with a lightweight 110-particle renderer. **Full screen** hides all chrome; move the pointer to fade in file info, play state, progress, the exit button and the visual selector together.

Example: local audiobook chapter `book1_chapter01.mp3`.

![Particle visualizer](docs/media-particles.jpg)
![Particle visualizer fullscreen](docs/media-particles-fullscreen.jpg)

## Wasteland backgrounds

Backgrounds apply to the home page **and every plugin page**. Choose from eleven bundled illustrated backgrounds, upload your own, or select **No background image** to keep only the dark terminal backdrop:

- Wasteland Dunes
- Rust Highway
- Toxic Canyon
- Night Outpost
- Rust Pump
- Desert Relay
- Dome Mall
- Archive Vault
- Book Dome
- Night Rail
- Sky Library

Custom images are stored locally in:

```text
~/.wasteland_browser/bg_screens
```

![Background picker](docs/background-picker-en.jpg)

<details>
<summary><b>More background screenshots</b></summary>

![Rust Pump background](docs/background-rust-pump.jpg)

![Background on an inner PDF page](docs/background-inner-pdf.jpg)

![No background option](docs/background-none.jpg)

</details>

## Quick start — Web

Requirements: `make`, `curl` (or `wget`) and `tar`. Node, npm, ffmpeg and Chromium are installed automatically on first run.

```bash
make up
```

Open <http://127.0.0.1:5178>.

`make up` runs `scripts/bootstrap.sh`, which:

1. finds or downloads Node 22 (local `.runtime/node`, no sudo);
2. installs npm dependencies;
3. installs `ffmpeg-static`;
4. installs Playwright Chromium when no Chrome/Chromium is present;
5. builds `dist/` if missing;
6. starts the local Express server.

Useful commands:

| Command | Result |
| --- | --- |
| `make up` | Detect environment, install missing pieces, start the web server |
| `make bootstrap` | Environment check/install only |
| `make status` | Process + login status |
| `make down` | Stop the server |
| `make package` | Portable web package → `release/wasteland-archive-1.4.0.tar.gz` |
| `make app` | Native macOS apps (arm64 + Intel x64) → `.app` + zip + dmg |
| `make app-win` | Windows x64 portable app → `Wasteland-Archive-win-x64.zip` |

## Native macOS app

```bash
make app
```

Outputs (Apple Silicon + Intel):

```text
release/native/Wasteland-Archive-mac-arm64-1.4.0.dmg
release/native/Wasteland-Archive-mac-arm64-1.4.0.zip
release/native/Wasteland-Archive-mac-x64-1.4.0.dmg
release/native/Wasteland-Archive-mac-x64-1.4.0.zip
```

Both DMGs contain the app plus an **Applications shortcut**. Open the DMG and drag **废土馆藏.app** onto Applications. The app bundles Node, Chromium, `ffmpeg-static` and Playwright headless Chromium. It starts its own internal server on the stable port **5278** and stops it when the app quits.

- App data: `~/Library/Application Support/wasteland-archive`
- Custom backgrounds: `~/.wasteland_browser/bg_screens`
- The app is ad-hoc signed, not notarized. If Gatekeeper blocks a downloaded copy, right-click → Open, or run:
  `xattr -dr com.apple.quarantine "废土馆藏.app"`

![Native app](docs/native-app.jpg)

## Windows portable app

```bash
make app-win
```

Output:

```text
release/native/Wasteland-Archive-win-x64-1.4.0.zip
```

Unzip it on Windows 10/11 x64 and run **废土馆藏.exe**. This is a portable build — no installer, no Node installation. It bundles Windows Electron, ffmpeg and Playwright headless Chromium.

- Windows app data: `%APPDATA%\wasteland-archive`
- Custom backgrounds: `%USERPROFILE%\.wasteland_browser\bg_screens`
- The build is unsigned; Windows SmartScreen may show a warning on first run.

## Language packs

The UI chrome and plugin metadata are translated through `src/i18n/locales/en.js` and `zh.js`. Add another language by copying a locale file, importing it in `src/i18n/index.js`, and adding it to `localeOptions`.

The top bar language switch persists the choice in localStorage. A reload is optional, not required.

## Data locations

| What | Web | Native app |
| --- | --- | --- |
| Magazine archive | `data/issues` | `~/Library/Application Support/wasteland-archive/data/issues` |
| Auth token | `data/auth.json` | same under native app data |
| Media library index / positions / subtitles | `~/.wasteland_archive/media-index.json` | `~/Library/Application Support/wasteland-archive/media-index.json` |
| PDF / EPUB / image libraries | IndexedDB `wasteland-browser` | same IndexedDB, app profile |
| Legacy 1.0.x media Blobs | purged automatically once at startup | same |
| Custom backgrounds | `~/.wasteland_browser/bg_screens` | shared with the same path |
| HLS transcode segments | server-library items: memory only, cleared on stop; legacy upload route: OS temp directory, auto-cleaned | OS temp directory (shared) |

**Upgrading from 1.0.x:** those versions copied every imported media file into IndexedDB as a Blob, which is what could grow to hundreds of GB in the app profile. 1.1.8 clears the legacy `media`, `mediaFolders` and `mediaTranscodes` stores once at startup; PDF and image-folder data are left untouched. The new server media index stores paths only.

On Windows the native archive is under:

```text
%APPDATA%\wasteland-archive\data\issues
```

The MKX **OPERATOR NOTES** panel shows the exact absolute path for the current machine, and the button next to it opens that directory in Explorer. Use **复制数据目录** to copy the full path.

To move magazines into the native app, quit the app, copy the contents of your web `data/issues` into the native `.../data/issues`, and reopen the app.

## Architecture

```text
Vue 3 + Vuetify + Vite
        │
        ├─ plugin deck / i18n / backgrounds
        │
        └─ local Express server
             ├─ MKX API + Playwright sync
             ├─ local archive files
             ├─ ffmpeg-static → HLS segments
             ├─ PDF.js vendor assets
             └─ background upload API

Electron (optional native shell)
  spawns the Express server with Electron's Node
  loads the same UI in a BrowserWindow
```

- PDF.js renders PDFs locally; worker and CMaps are served by the local server.
- The EPUB reader is dependency-free: the ZIP is inflated in the browser with `DecompressionStream`, and chapters are served to a sandboxed frame from in-memory blob URLs.
- Media source files stay in their original folders. The app stores the library index, playback positions and subtitles outside `data/`; server-library transcode segments are held in memory only. No media is copied into `data/` or IndexedDB.
- `~/.wasteland_browser/bg_screens` is the only shared user directory outside the app bundle.

## Browser support

- Current Chrome, Edge, Safari and Firefox.
- Tested with Chromium, Firefox and WebKit for home, MKX, PDF, images and media basics.
- Persistent image-folder handles use the File System Access API (Chromium). Safari/Firefox use a compatible folder picker and mark session folders as temporary.
- The EPUB reader needs `DecompressionStream` (Chrome/Edge 103+, Safari 16.4+, Firefox 113+). Unsupported browsers report a clear error instead of failing silently.
- Media codecs depend on the browser; the support matrix reports native / maybe / needs transcode at runtime.

## Project layout

```text
electron/        Electron main process and native data migration
server/          Express API, archive store, HLS transcoding, backgrounds
src/             Vue 3 app, plugins, i18n, stores
bg_screens/      Bundled backgrounds + manifest
build/           App icon assets
scripts/         Bootstrap, native packaging helpers
docs/            Screenshots used by this README
langs/           Translated READMEs
```

## FAQ

**Is this a Calibre replacement?**
No. Calibre manages and converts a *library*; Wasteland Archive is a *reader and player* for
files that already sit in folders you control. It does not convert formats or maintain a
metadata database.

**Do I have to log in?**
No. Only the MKX magazine plugin has an account, because it syncs a subscriber back-issue
index. Everything else works with zero sign-in.

**Where are my files?** Exactly where they were. Media and archive sources are never copied
into `data/` or IndexedDB — the app stores only paths plus playback/reading positions.

**Does it phone home?** The only network calls are the MKX sync you trigger and a background
GitHub Releases update check (cached 6 hours, disable by not using the update badge).

**Can I use it as a plain folder-based comic/manga reader?**
Yes — the image browser handles folders with keyboard paging, sorting and a lightbox.

**Why does a video need transcoding?** Browsers only decode a limited codec set. Files outside
it are remuxed or re-encoded on demand into H.264/AAC HLS segments held in memory.

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| macOS says the app "is damaged" or is from an unidentified developer | It is ad-hoc signed, not notarized. Run `xattr -dr com.apple.quarantine "废土馆藏.app"`, or right-click → Open. |
| Windows SmartScreen warns on first run | The build is unsigned. Choose **More info** → **Run anyway**. |
| `make up` fails while downloading Node | Install `curl` or `wget` and `tar`, or place a Node 22 build in `.runtime/node` manually. |
| Port 5178 already in use | Stop the previous server with `make down`, then `make up`. |
| A video shows "needs transcode" and stalls | Update to 1.4.0+; older builds buffered the whole file. Also confirm `ffmpeg-static` installed during bootstrap. |
| EPUB opens as an error | The EPUB reader needs `DecompressionStream` (Chrome/Edge 103+, Safari 16.4+, Firefox 113+). |
| Image folders are "temporary" in Safari/Firefox | Persistent handles need the File System Access API, which is Chromium-only. |

## Contributing

Issues and pull requests are welcome — bug reports, translations and new language packs
especially.

1. Fork and branch from `main`.
2. Run `make up` to get a local dev server at <http://127.0.0.1:5178>.
3. Keep changes scoped; update `CHANGELOG.md` and both READMEs when user-visible.
4. Open a PR describing the user-visible change.

See [`AGENT.md`](AGENT.md) for the architecture briefing and
[`.github/CONTRIBUTING.md`](.github/CONTRIBUTING.md) for the full guide.

## Privacy

- The main menu never asks for an account.
- MKX credentials stay in the browser; the server caches only a token.
- Local media and archives stay on this machine. The HLS transcoder listens only on `127.0.0.1`.
- `data/`, `.runtime/`, `node_modules/`, `release/` and native resources are ignored by git.

## License

MIT © Jacob Cui. See [`LICENSE`](LICENSE).

---

<div align="center">

**If Wasteland Archive is useful to you, [give it a star](https://github.com/jacobcui/wastland-archive/stargazers) ⭐ — it helps others find a local-first alternative.**

Repository: <https://github.com/jacobcui/wastland-archive>

</div>
