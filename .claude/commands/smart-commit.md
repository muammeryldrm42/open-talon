Generate a smart, semantic commit message for the current changes.

Context: $ARGUMENTS (optional additional context about the changes)

## Instructions

1. **Analyze current changes**:
   - Run `git diff --staged` to see staged changes
   - Run `git diff` to see unstaged changes
   - Run `git status` to see the full picture

2. **Understand the changes**:
   - What files were modified, added, or deleted?
   - What is the nature of the change? (feature, fix, refactor, docs, test, etc.)
   - What is the intent behind the changes?
   - Are there breaking changes?

3. **Check the project's commit conventions**:
   - Look at `git log --oneline -20` for existing patterns
   - Check for commitlint config, .commitlintrc, or conventional commits setup
   - Follow the project's existing style

4. **Generate the commit message** following Conventional Commits:

```
<type>(<scope>): <short description>

<body - what and why, not how>

<footer - breaking changes, issue refs>
```

**Types**: feat, fix, docs, style, refactor, perf, test, build, ci, chore
**Scope**: The module/component affected

5. **Stage appropriate files** if not already staged:
   - Stage files related to the logical change
   - Don't mix unrelated changes in one commit
   - If changes should be split into multiple commits, suggest that

6. **Create the commit**

## Rules
- Subject line max 72 characters
- Use imperative mood ("add" not "added" or "adds")
- Don't end subject with period
- Body wraps at 72 characters
- Reference issues/PRs in footer
- Mark breaking changes with BREAKING CHANGE: in footer
