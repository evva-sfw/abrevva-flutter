# Proposal

## Why

The repository already ignores `.opencode/`, but its contents remain tracked, so local OpenCode files continue to appear in Git changes. Stop tracking those files while preserving the local directory and its contents.

## What Changes

- Remove the tracked `.opencode/` files from the Git index without deleting them from the working tree.
- Keep the existing `.gitignore` rule for `.opencode/` so the local files remain ignored.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None. This is repository housekeeping and does not change product behavior; `skip_specs: true` is set for this change.

## Impact

- Git index: the currently tracked files under `.opencode/` will be staged for removal.
- Local filesystem: `.opencode/` and its contents will remain in place.
- `.gitignore`: the existing `.opencode/` ignore rule is retained; unrelated local edits are preserved.
