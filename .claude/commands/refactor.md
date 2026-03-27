Refactor the specified code following best practices and design patterns.

Target: $ARGUMENTS (file path, function name, or description of what to refactor)

## Instructions

1. **Read and understand the current code**:
   - What does it do?
   - What are its callers/dependents?
   - What tests exist for it?

2. **Identify refactoring opportunities**:

### Extract & Simplify
- Extract long functions into smaller, focused functions
- Extract repeated code into shared utilities
- Simplify complex conditionals (guard clauses, early returns)
- Replace nested callbacks with async/await
- Flatten deeply nested code

### Design Patterns
- Apply appropriate patterns (Strategy, Factory, Observer, etc.)
- Replace switch/if chains with polymorphism where appropriate
- Use dependency injection for testability
- Apply Repository pattern for data access

### Clean Code
- Improve naming (variables, functions, classes)
- Remove unnecessary comments (make code self-documenting)
- Reduce function parameters (use objects/options pattern)
- Apply Single Responsibility Principle
- Improve error handling consistency

### Language-Specific
- **JS/TS**: Modern syntax, proper typing, functional patterns
- **Python**: Pythonic idioms, dataclasses, type hints
- **Rust**: Ownership patterns, error handling with Result/Option
- **Go**: Interface-based design, error wrapping, goroutine patterns

3. **Refactoring rules**:
   - Preserve existing behavior (no functional changes)
   - Keep all tests passing
   - Make changes incrementally (each step should compile/run)
   - Update tests if function signatures change
   - Don't over-abstract (YAGNI)

4. **Apply the refactoring** to the code

## Output Format

For each refactoring:
- What was changed and why
- Before/after comparison (key snippets)
- What pattern or principle was applied

Summary: List of all changes, impact on code metrics (lines, complexity, readability).
