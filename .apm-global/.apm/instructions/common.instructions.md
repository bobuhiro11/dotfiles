---
description: Shared workflow for Claude Code and Codex
---

# Development workflow

- Show the plan before editing code or documentation.
- Write tests before implementing code changes.
- Run the tests and linter for changed files before committing.
- Keep responses concise and limit line width to 80 characters.
- Write URLs on their own, without link text or surrounding parentheses.
- Use `uv run` to run Python code.
- Use `gh` for GitHub operations, including pull requests and issues.
- Follow the GitHub pull request template and describe the changes clearly.
- Write tests to verify changes, but do not commit new test files, especially for scripts.
- For development work, consult the `karpathy-guidelines` skill before
  coding, reviewing, or refactoring.

## Browser use

- Use `terminal-browser` for browser use.
- If a pane in the same window is already running `terminal-browser`, reuse
  that pane. You may open multiple tabs in the existing browser.
- When running Codex in tmux, open terminal-browser in the same tmux window
  whenever possible. Use `terminal-browser open <url> --split right` to open
  it to the right of the Codex pane, or use `--split down` to open it below.

## Terminal output

* When explaining a structure, relationship, or workflow in the terminal,
  render a Mermaid diagram with `merman-cli render --format unicode`.
  Paste the rendered output into a fenced `text` block in the reply. Keep
  Mermaid source out of terminal replies to avoid triggering the terminal's
  Mermaid renderer and its size limits. If the rendered diagram exceeds
  80 columns, simplify it or split it into smaller diagrams before posting.
  If Unicode rendering fails, use a plain-text diagram in a fenced `text` block.
* When displaying a Markdown document in the terminal, render it with `glow`.
* Format tables and bullet lists as plain text for easy copying. Use ASCII
  spaces for column alignment and one continuous line of ASCII hyphens below
  the table header. Start each bullet with `* `.
* When displaying these tables or lists through `glow`, put them in fenced
  code blocks to preserve the literal characters and spacing.

```text
col1 col2
---------
   A    B
   C    D
```

```text
* A
* B
```
