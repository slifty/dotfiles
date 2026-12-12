---
name: adopt-lint-rules
description: Fix lint or formatting failures caused by new or stricter lint rules, or by a formatter update (such as Prettier or one of its plugins). Use when a dependency update (such as a Dependabot PR) fails lint or a format check, or when enabling a lint rule that existing code does not pass.
---

Every commit must pass the project's checks on its own. Project rules win on
conflict. This skill does not grant permission to commit or push.

This skill is the agreed approach. Don't ask whether to follow it; ask only
for the permissions it does not grant.

1. Find every failing rule, and confirm the failures come from the update.
2. Amend the update commit to turn off only those rules, in one temporary
   config block. Keep its author and message. Leave new rules that already
   pass enabled. In ESLint, label the block:

    ```js
    // Rules the code does not pass yet. Each comes out of this block in a
    // commit of its own, alongside whatever it took to satisfy it.
    ```

3. Add one commit per rule that turns it back on, fixes the code, and updates
   any docs the rule makes inaccurate. Remove the block with the last rule.
4. Title each commit with the rule in backticks:

    ```
    Enable `foo/bar` lint rule
    ```

5. Run lint, tests, and build on every commit, not just the last one.
6. Before a force-push, fetch and check for new remote commits. Pin the lease
   to the commit being replaced.

If a rule doesn't suit the project, ask before leaving it off permanently.

## Formatter changes

A formatter update (Prettier, a Prettier plugin, and the like) has no rules to
turn off, so treat each package that changes the output as one rule:

1. Find which package changes the output, and check that the reformatted code
   behaves and renders the same.
2. In the update commit, add the files it reformats to the formatter's ignore
   file in one temporary, labelled block:

    ```
    # Files not yet formatted for prettier-plugin-svelte 4.2. Each comes out of
    # this block in a commit of its own, alongside the reformatting it took.
    ```

3. Add one commit per package that removes its entries and reformats only
   those files. Title it with the package and version:

    ```
    Apply `prettier-plugin-svelte` 4.2 formatting
    ```
