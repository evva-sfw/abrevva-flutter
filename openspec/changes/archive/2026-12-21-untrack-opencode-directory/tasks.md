# Tasks

## 1. Stop tracking local OpenCode files

- [x] 1.1 Remove `.opencode/` from the Git index only (for example, `git rm --cached -r .opencode`) and verify `git ls-files .opencode` returns no tracked paths while `test -d .opencode` succeeds and the local files remain present.
- [x] 1.2 Confirm `.gitignore` still contains the `.opencode/` rule and preserve unrelated existing edits; verify with `git check-ignore .opencode/commands/opsx-apply.md`.
