Perform a thorough code review on the specified files or changes.

Target: $ARGUMENTS (if empty, review all staged/unstaged changes via `git diff`)

## Instructions

1. **Read the target files** or diff output carefully
2. **Analyze** the code for the following categories:

### Bug Detection
- Logic errors, off-by-one errors, null/undefined handling
- Race conditions, deadlocks, resource leaks
- Incorrect error handling or missing error paths
- Edge cases not covered

### Security Issues
- Injection vulnerabilities (SQL, XSS, command injection)
- Authentication/authorization flaws
- Sensitive data exposure (hardcoded secrets, logging PII)
- Insecure dependencies or configurations

### Performance
- N+1 queries, unnecessary iterations
- Memory leaks, large allocations
- Missing caching opportunities
- Blocking operations in async code

### Code Quality
- Readability and naming conventions
- DRY violations (duplicated logic)
- SOLID principle violations
- Missing or incorrect types
- Overly complex functions (high cyclomatic complexity)

### Best Practices
- Framework/library misuse
- Missing input validation at boundaries
- Incorrect concurrency patterns
- Missing or misleading comments

## Output Format

Organize findings by severity:

**CRITICAL** - Must fix before merge (bugs, security issues)
**WARNING** - Should fix (performance, maintainability)
**SUGGESTION** - Nice to have (style, minor improvements)

For each finding:
- File and line number
- Description of the issue
- Suggested fix with code example
- Why it matters

End with a summary: total findings count by severity and overall assessment (approve, request changes, or needs discussion).
