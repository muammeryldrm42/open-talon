Analyze test coverage gaps and generate tests to improve coverage.

Target: $ARGUMENTS (if empty, analyze entire project)

## Instructions

1. **Run existing coverage** if possible:
   - `npx jest --coverage` / `npx vitest --coverage`
   - `pytest --cov` / `coverage run`
   - `go test -coverprofile`
   - `cargo tarpaulin`

2. **If coverage tools are not available**, manually analyze:
   - Read source files and their corresponding test files
   - Identify functions/methods without any test coverage
   - Find code branches (if/else, switch, try/catch) not exercised by tests
   - Detect untested error handling paths

3. **Identify coverage gaps**:
   - Uncovered functions/methods
   - Uncovered branches (if/else paths)
   - Uncovered error handlers (catch blocks, error callbacks)
   - Uncovered edge cases
   - Files with no corresponding test file

4. **Generate targeted tests** for the gaps:
   - Focus on the most impactful uncovered code first
   - Prioritize business logic over boilerplate
   - Prioritize error paths (they're often the least tested)
   - Generate minimal tests that cover maximum new lines

5. **Write the test files** following existing project conventions

## Output Format

### Coverage Analysis
- Current coverage percentage (if available)
- Top uncovered files/functions
- Uncovered branch analysis

### Generated Tests
- New test files created
- Number of new test cases
- Estimated coverage improvement

### Recommendations
- Files that need the most testing attention
- Suggestions for testing hard-to-test code (dependency injection, mocking strategies)
