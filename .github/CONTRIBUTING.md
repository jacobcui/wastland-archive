# Contributing to Wasteland Archive

Thanks for helping improve Wasteland Archive. Bug reports, translations and
focused pull requests are all welcome.

## Reporting a bug

Use the [bug report template](https://github.com/jacobcui/wastland-archive/issues/new/choose)
and include:

- Version (the badge in the top bar) and platform (macOS arm64 / Intel, Windows x64, or web).
- Whether you run the **native app** or `make up` in a browser.
- Exact steps, what you expected, and what happened.
- Console or server output if available (`make logs` in web mode).

Please do **not** paste MKX credentials or `data/auth.json` contents into an issue.

## Suggesting a feature

Open a [feature request](https://github.com/jacobcui/wastland-archive/issues/new/choose).
Describe the problem before the solution — it keeps the discussion useful.

## Development setup

Requirements: `make`, `curl` (or `wget`) and `tar`. Everything else is installed
automatically on first run.

```bash
git clone https://github.com/jacobcui/wastland-archive.git
cd wasteland-archive
make up          # bootstrap + start on http://127.0.0.1:5178
make dev         # foreground dev mode with Vite HMR
make down        # stop
make logs        # tail the server log
```

See [`AGENT.md`](../AGENT.md) for the architecture briefing and
[`README.md`](../README.md#project-layout) for the directory layout.

## Pull requests

1. Branch from `main` with a descriptive name (`fix/hls-seek-stall`).
2. Keep the change scoped — one concern per PR.
3. Match the existing code style; the project is plain Vue 3 + Vuetify + Vite, no linter step.
4. Update `CHANGELOG.md` with a short entry under an `Unreleased` heading for any user-visible change.
5. Update **both** `README.md` and `langs/README.zh-CN.md` when behaviour or commands change.
6. Open the PR and describe the user-visible effect; link the issue it closes.

## Adding a language pack

The UI chrome and plugin metadata are translated through `src/i18n/locales/`.

1. Copy `src/i18n/locales/en.js` to `<code>.js` and translate the values.
2. Import it in `src/i18n/index.js`.
3. Add it to `localeOptions` so it appears in the top-bar switch.
4. Add a `langs/README.<code>.md` and link it from both READMEs.

## Translations and docs

Documentation fixes need no code changes. If you spot an inaccurate path, command
or screenshot, a PR with just that fix is very welcome.

## License

By contributing you agree your contributions are licensed under the
[MIT License](../LICENSE).
