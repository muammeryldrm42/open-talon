Debug and fix failing tests.

Target: $ARGUMENTS (if empty, find and fix all failing tests)

## Instructions

1. **Run the test suite** to identify failures:
   - Detect the test runner from project config
   - Run tests and capture output
   - Parse failure messages, stack traces, and assertion errors

2. **For each failing test, analyze**:
   - Is the test correct but the code is broken? (Bug in source)
   - Is the code correct but the test is wrong? (Bug in test)
   - Is it a flaky test? (Timing, ordering, or external dependency issue)
   - Is it a test environment issue? (Missing setup, wrong config)

3. **Diagnose the root cause**:
   - Read the failing test and the code it tests
   - Check recent changes that might have broken it (`git log`, `git diff`)
   - Look for common patterns:
     - Changed function signature not reflected in test
     - Updated return type or error format
     - Mock not matching current implementation
     - Async/timing issues
     - Snapshot needs updating
     - Environment variable or config change

4. **Fix the issue**:
   - If source code bug: fix the source code
   - If test bug: update the test to match correct behavior
   - If flaky: add proper waits, retries, or fix the underlying race condition
   - If environment: update setup/config

5. **Verify the fix** by running the tests again

## Output Format

For each fixed test:
- Test name and file
- Failure reason
- Root cause analysis
- Fix applied (source code or test)
- Verification status

Summary: Total tests fixed, remaining failures (if any), and recommendations.
