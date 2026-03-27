Generate a detailed pull request description for the current branch.

Context: $ARGUMENTS (optional PR title or additional context)

## Instructions

1. **Analyze the branch**:
   - Find the base branch: `git merge-base HEAD main` (or master/develop)
   - Get all commits: `git log --oneline <base>..HEAD`
   - Get the full diff: `git diff <base>..HEAD --stat` and `git diff <base>..HEAD`
   - Count changes: files changed, insertions, deletions

2. **Understand the changes**:
   - What feature/fix/improvement does this branch implement?
   - What files were modified and why?
   - Are there breaking changes?
   - Are there new dependencies?
   - Are there database migrations?
   - Are there configuration changes?

3. **Generate the PR description**:

### Title
- Short, descriptive (under 72 chars)
- Use conventional prefix if project does (feat:, fix:, etc.)

### Summary
- 2-3 bullet points explaining what this PR does
- The problem it solves
- The approach taken

### Changes
- Grouped list of changes by category/module
- Key implementation decisions

### Testing
- How to test this PR
- What tests were added/modified
- Manual testing steps if needed

### Screenshots/Examples (if applicable)
- Before/after for UI changes
- Example API requests/responses
- CLI output examples

### Checklist
- Tests passing
- Documentation updated
- No breaking changes (or documented)
- Migration steps (if needed)

## Output Format

Output the complete PR description in markdown, ready to paste into GitHub/GitLab. Also suggest reviewers if you can determine relevant code owners.
