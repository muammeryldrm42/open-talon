Safely undo or reverse git operations with guidance.

Target: $ARGUMENTS (what to undo, e.g., "last commit", "merge", "rebase", "staged files")

## Instructions

1. **Understand current state**:
   - Run `git status` to see working tree state
   - Run `git log --oneline -10` to see recent history
   - Run `git reflog -10` to see recent operations
   - Check if there are uncommitted changes

2. **Determine what to undo** based on the request:

### Undo Last Commit
- **Keep changes staged**: `git reset --soft HEAD~1`
- **Keep changes unstaged**: `git reset HEAD~1`
- **Discard changes entirely**: `git reset --hard HEAD~1` (DANGEROUS - confirm first)

### Undo Staging
- **Unstage all**: `git reset HEAD`
- **Unstage specific file**: `git reset HEAD <file>`

### Undo Working Directory Changes
- **Discard changes in file**: `git checkout -- <file>` (DANGEROUS - confirm first)
- **Discard all changes**: `git checkout .` (DANGEROUS - confirm first)

### Undo Merge
- **Before push**: `git reset --hard ORIG_HEAD`
- **After push**: `git revert -m 1 <merge-commit>`

### Undo Rebase
- **Using reflog**: Find pre-rebase state and `git reset --hard <ref>`

### Undo Push
- **Revert the commits**: `git revert <commit-range>` then push

### Undo File Deletion
- **If committed**: `git checkout HEAD -- <file>`
- **If staged**: `git checkout --staged <file>`

3. **IMPORTANT SAFETY RULES**:
   - ALWAYS explain what will happen before executing
   - ALWAYS warn about data loss risk
   - NEVER use --force without explicit confirmation
   - Prefer `git revert` over `git reset --hard` for shared branches
   - Check if the branch has been pushed before destructive operations

4. **Execute the undo** after confirmation

## Output Format

1. Current state analysis
2. Recommended undo action with explanation
3. What will happen (changes kept/lost)
4. The command(s) to execute
5. Verification steps after undo
