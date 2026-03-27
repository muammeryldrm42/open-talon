Intelligently update test snapshots, reviewing changes for correctness.

Target: $ARGUMENTS (if empty, update all outdated snapshots)

## Instructions

1. **Run tests** to identify snapshot failures:
   - `npx jest --verbose` / `npx vitest`
   - `cargo insta test`
   - Or the project's specific snapshot test runner

2. **For each outdated snapshot**:
   - Read the test that generates the snapshot
   - Compare the old snapshot with the new output
   - Determine if the change is:
     - **Expected**: Intentional code change that should update the snapshot
     - **Unexpected**: Possible regression or bug
     - **Cosmetic**: Formatting/whitespace changes only

3. **Review changes carefully**:
   - Check if the snapshot diff matches recent code changes
   - Verify structural changes make sense (added/removed fields, changed values)
   - Flag any suspicious changes (missing data, changed error messages, null values appearing)

4. **Update snapshots** that are confirmed correct:
   - `npx jest -u` / `npx vitest -u` for JS/TS
   - `cargo insta accept` for Rust
   - Or manually update inline snapshots

5. **Do NOT update** snapshots that look like regressions - flag them instead

## Output Format

### Updated Snapshots
- Snapshot file/test name
- Summary of what changed
- Reason for update (expected change)

### Flagged Snapshots (Not Updated)
- Snapshot file/test name
- What changed
- Why it looks suspicious

### Summary
- Total snapshots reviewed
- Updated / Skipped / Flagged counts
