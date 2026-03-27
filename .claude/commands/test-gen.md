Generate comprehensive tests for the specified code.

Target: $ARGUMENTS (file path or function name to test)

## Instructions

1. **Read the target code** and understand its:
   - Input/output behavior
   - Edge cases and boundary conditions
   - Error handling paths
   - Dependencies and side effects

2. **Detect the testing framework** from the project:
   - JavaScript/TypeScript: Jest, Vitest, Mocha, Playwright, Cypress
   - Python: pytest, unittest
   - Rust: built-in #[test], proptest
   - Go: testing package, testify
   - Java: JUnit, TestNG, Mockito
   - Ruby: RSpec, Minitest

3. **Generate tests** covering:

### Unit Tests
- **Happy path**: Normal expected behavior
- **Edge cases**: Empty inputs, null/undefined, zero, max values, empty strings
- **Boundary values**: Min/max of ranges, off-by-one
- **Error cases**: Invalid inputs, missing required fields, type mismatches
- **State transitions**: Before/after state changes

### Integration Tests (if applicable)
- API endpoint tests with request/response validation
- Database operations with setup/teardown
- External service interactions with mocks

### Test Quality
- Use descriptive test names that explain the scenario
- Follow AAA pattern (Arrange, Act, Assert)
- One assertion concept per test
- Use appropriate matchers (toBe, toEqual, toContain, etc.)
- Mock external dependencies, not the unit under test
- Use factories/fixtures for test data, not hardcoded values

4. **Place tests** in the correct location:
   - Follow the project's existing test file naming convention
   - Co-locate or use `__tests__`/`tests` directory as per project convention

## Output Format

Create the test file(s) with:
- Clear test suite organization (describe/context blocks)
- All test cases with descriptive names
- Setup/teardown as needed
- Inline comments for complex test scenarios

Report: Number of test cases generated, categories covered, and any edge cases that need manual verification.
