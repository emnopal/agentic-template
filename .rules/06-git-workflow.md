# Git, Branch, and Commit Rules

## Git State and Branch Safety

- Check `git status`, current branch, and recent commits at session start. Never overwrite uncommitted user work.
- **Warning**: Do not commit, push, force-push, or merge directly into `main` unless the user explicitly asks.
- Route changes to `main` through a reviewed pull request by default.
- Do not push to a remote unless the user explicitly asks.
- Never force-push a shared branch unless the user names that branch and requests a force-push.
- Never bypass Git hooks with `--no-verify`.

## Atomic Commits

- Make one commit per finished, verified logical change after tests, lint, and type checks pass.
- Do not batch unrelated changes into one commit. Split work if the summary requires "and" for two topics.
- Put the code change, test, migration, `.docs/` update, `.plans/` update, and `.tracker/` entry in the same commit.

## Conventional Commits 1.0.0

Format commit messages as `<type>(<scope>): <summary>` with an optional body explaining why.

- **Allowed types**: `feat`, `fix`, `refactor`, `perf`, `style`, `docs`, `test`, `build`, `ci`, `chore`.
- **Summary rules**: Use imperative mood, lowercase text, 72 characters maximum, and no trailing period.
- **Breaking changes**: Append `!` after `<scope>` and add a `BREAKING CHANGE:` line in the commit body.
