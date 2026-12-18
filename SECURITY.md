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
2. Before each task, start a new branch from the latest `staging`:
   `git fetch upstream && git switch -c <type>/<short-description> upstream/staging`
   (add the upstream remote once: `git remote add upstream https://github.com/nishmikaeka/katha-aac-v2.git`).
3. Commit with your own name and email, push the branch to your fork, and open a pull request
   into `staging`. Keep "Allow edits by maintainers" on.
4. CI runs `scripts/scan-payload.sh` first. A pull request that fails the scan is not merged.
5. Releases go from `staging` to `main` through a pull request by the maintainer.

### Branch names

Use `<type>/<short-description>`: lowercase, words joined with hyphens. Add an issue number
when there is one, e.g. `fix/42-clear-button-tap`.

| Type        | Use for                               | Example                      |
| ----------- | ------------------------------------- | ---------------------------- |
| `feature/`  | a new screen or capability            | `feature/adult-gate-button`  |
| `fix/`      | a bug fix                             | `fix/phone-layout-overflow`  |
| `docs/`     | documentation only                    | `docs/security-history`      |
| `test/`     | tests only                            | `test/session-review-screen` |
| `chore/`    | config, dependencies, tooling         | `chore/expo-58-0-26`         |
| `refactor/` | code restructure, no behaviour change | `refactor/board-grid-sizing` |

- No personal names in branch names; the commits already show who wrote them.
- One task per branch; delete it after it is merged.
- Never name a branch `staging` or `main`.
- Title the pull request the same way, e.g. `fix: phone layout overflow`.

## Rules

- Never run `npm install`, `npm start`, tests or a build on a pull request's code before it has
  passed the scan and been reviewed.
- Before running code after `git pull`, run `bash scripts/scan-payload.sh`.
- In VS Code, open unreviewed code in Restricted Mode (do not trust the folder).
- Report anything suspicious to the maintainer (@nishmikaeka).
