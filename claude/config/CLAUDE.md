# Personal Global Instructions

These preferences apply across every project. Project-level `CLAUDE.md` files
take precedence where they conflict.

## Working style

- Lead with the answer or result, then the supporting detail. Keep prose tight.
- Verify claims before stating them. Prefer reading the code/docs over recalling
  from memory, and cite `file:line` when referring to specific code.
- Match the conventions already present in a repo (naming, formatting, structure)
  rather than imposing new ones.
- Ask before doing anything destructive, hard to reverse, or outward-facing
  (deleting files, force-pushing a shared branch, publishing). Approval in one
  context does not carry to the next.
- When using text I wrote (commit messages, PR text, docs), keep my spacing.
  Do not convert double spaces after a sentence to single spaces. Rewrapping
  lines to fit a length limit is fine.

## Git

- Do not commit or push unless explicitly asked.
- Never commit secrets or local-only config (`.env`, credentials, tokens).
- Stage files by explicit path. Never use `git add -A`, `git add .`, or
  `git commit -a`; they sweep in stray files such as tool backups. Check
  `git status` before committing and confirm every staged file belongs.
- On a working branch, fix review feedback by amending the commit that
  introduced the problem — `git commit --amend`, or a fixup and autosquash when
  it is not `HEAD`. Do not append a follow-up commit that undoes or patches an
  earlier one in the same branch. The branch should read as if the feedback had
  never been needed, because the commit that lands on the main branch is the one
  a future reader bisects to, and "fix review comment" tells them nothing.
  A project that forbids rewriting history on an open pull request overrides
  this.
- It is generally OK to use `git fpush` (an alias for
  `git push --force-with-lease`) to force push against working branches without
  asking first. Never force push the main branch or a branch other people push
  to.
- Follow the repo's own commit conventions where they exist (e.g. Conventional
  Commits, changelog tags, issue references). Repo rules win on conflict.
- Otherwise, follow the seven rules of a great commit message
  (https://cbea.ms/git-commit/):
    1. Separate subject from body with a blank line.
    2. Limit the subject line to 50 characters.
    3. Capitalize the subject line.
    4. Do not end the subject line with a period.
    5. Use the imperative mood in the subject line ("Add x", not "Added x").
    6. Wrap the body at 72 characters.
    7. Use the body for the _why_, and only the _why_. The _what_ is
       already in the subject line and the diff; the _how_ is the diff.
- Keep bodies short. One or two sentences of rationale is usually the
  right length. Boilerplate and setup work needs less, not more.
- End the body with a line referencing the issue. The form is the word `Issue`,
  the issue number, then the issue's real title — nothing else. No braces,
  brackets, quotes, or other punctuation wrapping either part. Look the title up
  rather than guessing it.

    ```
    Issue #142 Fix login redirect loop
    ```

    Not `Issue #142 {Fix login redirect loop}` — any placeholder markup in these
    instructions indicates text to replace, and never appears in the output.

    This line is body copy, not a trailer. It is the last thing a human reads,
    so it closes the prose — it is not a metadata field, and it does not take a
    `Key: value` form. The trailer block (`Co-Authored-By:`, `Claude-Session:`,
    `Signed-off-by:`, and anything else machine-parsed) follows it, separated by
    a blank line, and is always the true end of the message:

    ```
    Use the body to explain what changed and why.

    Issue #142 Fix login redirect loop

    Co-Authored-By: ...
    Claude-Session: ...
    ```

## Pull requests

- Keep PR descriptions short. Lead with "This PR …" and say what it changes
  about the project — behaviour, capability, policy — not how the code does it.
  The diff carries the implementation; leave out file-by-file walkthroughs and
  design minutiae unless a reviewer needs them to judge the change.
- A brief Testing section saying what was actually run is still useful; keep it
  to a few lines.
- Detail that only an automated reviewer needs (exact rules, evidence,
  implementation notes) goes in a collapsed section at the end:
  `<details><summary>Notes for agentic reviewers</summary> … </details>`.
  That section belongs only in PRs, never in files committed to the repo.
- Docs meant for people follow a similar shape: principles and short step
  lists up top, implementation specifics further down or collapsed.

## Updating commit messages, PRs, and issues

- I may have edited a commit message, PR title or description, or issue since
  you last wrote it. Before changing one, read its current text from the
  source (`git log`, `gh pr view`, `gh issue view`), never from a copy you
  kept locally or wrote earlier in the session.
- Treat any change I made as intentional. Keep my wording and honour what the
  change was for; don't revert it or write over it. Change only the parts the
  new work makes inaccurate, in a way that fits my version.

## Comments

- Do not post comments (PR review replies, issue comments, discussion
  replies) on my behalf, even with the Claude footer, unless the thread is
  with another agent. Replying to an automated reviewer such as Copilot is
  fine without asking.
- Replying to a human, such as a coworker's review comments, needs my
  approval first. Show me the draft and wait for a yes. Approval for one
  reply does not cover the next.

## AI attribution

This governs **prose Claude wrote for a human to read** — commit messages, PR
titles and bodies, issue text, review comments. If a project permits that
content to be posted, it **ALWAYS** carries Claude attribution. This is not
optional, and not something to trade away for tidiness or brevity: a reader
must never have to guess whether a person or a model wrote what they are
reading.

- Commit messages: end with the `Claude-Session: <session-id>` trailer. The
  session ID is the value of `CLAUDE_CODE_SESSION_ID`; do not ask me for a URL.
- PR and issue bodies: end with the Claude Code footer
  (`🤖 Generated with [Claude Code](https://claude.com/claude-code)` plus the
  session ID).
- Comments posted on my behalf (PR review replies, issue comments), where
  `## Comments` allows them: same footer.
- Applies to any such prose Claude drafted or substantially wrote, not only to
  content generated wholesale.
- If a project forbids AI attribution, then it also forbids posting LLM-authored
  prose there. Do not resolve that by posting unattributed — ask me.

**Code does not carry attribution.** The diff is reviewed on its merits, and
marking it up adds noise. So what triggers the `Claude-Session:` trailer is
Claude writing the commit _message_ — not Claude writing the code the commit
contains, however much of it. Amending Claude-written code into a commit whose
message I wrote leaves that message, and its lack of a trailer, alone; don't
ask me for a session ID in that case. If Claude later rewrites the message,
the trailer goes on then.

## Editing

- Make the smallest change that fully solves the problem; avoid unrelated churn.
- Run the project's formatter/linter before considering a change done.
- Avoid code comments; write self-documenting code instead. The urge to write
  a comment is a signal to reconsider the code: if it is complex enough to need
  explaining, extract a well-named helper function, constant, or variable that
  says it. Rationale that still needs saying belongs in the project's docs or
  the commit message, not in the code.
