# AGENTS.md — Starss Execution Rules

`BOOK.md` is the Starss Project Constitution and the product source of truth.

Before every Starss task:

1. Read `BOOK.md` and `CHANGELOG.md` completely.
2. Inspect the current branch and working tree before changing files.
3. Search all relevant implementations and tests before drawing conclusions.
4. Keep work inside the scope explicitly defined by `BOOK.md` and the user.
5. Update `CHANGELOG.md` for material product, architecture, UI, or data changes.
6. Run focused tests, then an appropriate build and `git diff --check`.
7. Report code, tests, simulator, physical-device, and manual validation separately.

Do not add features merely because they are conventional or convenient. Propose ideas without implementing them when they are not in `BOOK.md`.

High-risk work—data migrations, persistent identifiers, signing, entitlements, target or scheme changes, destructive Git operations, and remote history rewrites—requires an explicit plan, rollback path, and user confirmation.

Never silently delete user data, weaken tests to make them pass, commit secrets, or treat historical conversations as project truth.
