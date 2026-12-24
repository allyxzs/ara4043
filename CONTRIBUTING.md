# Contributing to ARA 4043 · Chronicler

Thanks for helping the Family Reunion Chronicler!

- **Crystal is primary**: core logic lives in `src/ara4043.cr`; keep `index.html` as the local-first page.
- **Local-first**: no accounts, no tracking; data stays on the device.
- **Trilingual**: keep EN/PT/ES strings in sync across README, guide and page.
- Run before opening a PR:

```sh
crystal spec
node tests/run.mjs
```

Small, focused commits with clear messages are welcome.
