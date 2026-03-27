Find and remove unused code, imports, variables, and functions in the codebase.

Target: $ARGUMENTS (if empty, scan the entire project)

## Instructions

1. **Scan for unused elements**:

### Unused Imports
- Imported modules/packages never referenced
- Named imports that are not used
- Type-only imports in runtime code (TS)

### Unused Variables & Constants
- Declared but never read variables
- Constants defined but never referenced
- Parameters that are never used (not part of interface contracts)

### Unused Functions & Methods
- Functions defined but never called
- Private methods with no callers
- Exported functions with no importers within the project
- Overridden methods that just call super without changes

### Unused Types & Interfaces
- Type definitions never referenced
- Interfaces with no implementors
- Enums with unused variants (be careful - may be used externally)

### Unused Files
- Files that are not imported by any other file
- Test files for deleted source files
- Config files for removed tools

### Dead Code Paths
- Code after return/throw/break/continue
- Conditions that are always true/false
- Catch blocks that can never trigger
- Feature flags that are permanently on/off
- Commented-out code blocks

2. **Verify before removing**:
   - Check if the code is used via dynamic imports, reflection, or string-based references
   - Check if it's part of a public API (exported from package entry point)
   - Check if it's referenced in config files, scripts, or CI
   - Check if it's used in tests

3. **Remove confirmed dead code** and clean up any resulting issues

## Output Format

List all dead code found, grouped by type:
- What was removed
- File and location
- Confidence level (certain / likely / possible)
- Bytes/lines saved

Summary: Total dead code removed and impact on codebase size.
