Find and clean up stale, merged, and unused git branches.

Target: $ARGUMENTS (options: "local", "remote", "all", or empty for all)

## Instructions

1. **Fetch latest remote state**:
   - `git fetch --prune origin`

2. **Identify branches to clean**:

### Merged Branches
- Local branches already merged into main/master/develop:
  `git branch --merged main`
- Remote branches already merged:
  `git branch -r --merged main`

### Stale Branches
- Branches with no commits in the last 3 months:
  Check last commit date for each branch
- Remote tracking branches where remote is gone:
  `git remote prune origin --dry-run`

### Orphaned Branches
- Branches that diverged significantly from main with no recent activity
- Branches with no associated PR (if detectable)

3. **Categorize branches**:
   - **Safe to delete**: Merged branches, pruned remote refs
   - **Likely safe**: Stale branches with no unique commits
   - **Review needed**: Branches with unmerged work

4. **NEVER delete without listing first**
5. **NEVER delete**: main, master, develop, release/*, or the current branch
6. **Ask for confirmation** before deleting

7. **Clean up**:
   - Delete confirmed local branches: `git branch -d <branch>`
   - Delete confirmed remote branches: `git push origin --delete <branch>`

## Output Format

### Branches Analysis

**Safe to Delete** (merged):
- branch-name (merged X days ago, last commit: date)

**Likely Safe** (stale):
- branch-name (last activity: X months ago, no unique commits)

**Review Needed** (unmerged work):
- branch-name (X commits ahead of main, last activity: date)

**Protected** (skipped):
- main, develop, etc.

### Summary
- Total branches analyzed
- Recommended for deletion
- Space to be recovered (if significant)

Ask for confirmation before proceeding with deletion.
