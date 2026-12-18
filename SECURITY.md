# Security

## Why this repository is new

The previous repository (`webasiWebApp/katha-aac`) was compromised in November–December 2026.
Malware on a contributor's PC stole GitHub credentials, rewrote commits on every branch and
force-pushed them. Do not clone, pull or check out anything from the old repository.

The malware added:

- code hidden after hundreds of spaces/tabs at the end of `babel.config.js`
- a file `init`, started by `"start": "node init && expo start"` in `package.json`
- `scripts/utils/session.py`, imported by `scripts/gen-app-icons.py`, which downloads
  JavaScript from an Ethereum transaction and runs it with `node`
- `config.bat` in `.gitignore`, and removed `.vscode/` from it

This repository's history was rebuilt from the old `main`, `bugfix/8889` and `charitha/feature`
branches. Each commit keeps its original author and date, with the malware removed from every commit.

If you ran `npm start`, `npm test`, a build, or `python scripts/gen-app-icons.py` from the old
repository, treat your PC as infected: check it, and change your passwords from a clean device.

## How to contribute

1. Fork this repository and clone **your fork into a new folder**. Never reuse an old folder.
2. Work on a branch in your fork and open a pull request. Keep "Allow edits by maintainers" on.
3. CI runs `scripts/scan-payload.sh` first. A pull request that fails the scan is not merged.

## Rules

- Never run `npm install`, `npm start`, tests or a build on a pull request's code before it has
  passed the scan and been reviewed.
- Before running code after `git pull`, run `bash scripts/scan-payload.sh`.
- In VS Code, open unreviewed code in Restricted Mode (do not trust the folder).
- Report anything suspicious to the maintainer (@nishmikaeka).
