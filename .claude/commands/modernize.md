Upgrade code to use modern language features and best practices.

Target: $ARGUMENTS (file path or directory to modernize)

## Instructions

1. **Detect the language and version**:
   - Check tsconfig.json, package.json (Node/TS/JS)
   - Check pyproject.toml, python version (Python)
   - Check Cargo.toml, edition (Rust)
   - Check go.mod (Go)

2. **Apply modern patterns based on language**:

### JavaScript/TypeScript
- `var` → `const`/`let`
- Callbacks → Promises → async/await
- `function` declarations → arrow functions (where appropriate)
- String concatenation → template literals
- `for` loops → `map`/`filter`/`reduce`/`for...of`
- `require` → `import`/`export`
- Object.assign → spread operator
- `.then().catch()` → `try/await/catch`
- `==` → `===`
- Optional chaining (`?.`) and nullish coalescing (`??`)
- Destructuring for function parameters
- TypeScript: `any` → proper types, use generics

### Python
- String formatting → f-strings
- Dict/list comprehensions where clearer
- `dataclass` or `attrs` for data containers
- Type hints for function signatures
- `pathlib` instead of `os.path`
- `walrus operator` where it improves readability
- `match/case` (3.10+) for complex conditionals
- Context managers for resource handling
- `from __future__ import annotations` for forward refs
- `enum` instead of string constants

### Rust
- Update to latest edition idioms
- Use `?` operator instead of explicit match on Result
- `impl Into<T>` for flexible function parameters
- Iterator chains instead of manual loops
- Derive macros where applicable
- `thiserror`/`anyhow` for error handling

### Go
- Errors: `fmt.Errorf` with `%w` for wrapping
- Generics (1.18+) where applicable
- `slog` for structured logging
- Context propagation patterns
- `errors.Is`/`errors.As` for error checking

3. **Rules**:
   - Don't change behavior, only modernize syntax/patterns
   - Keep all tests passing
   - Don't introduce unnecessary dependencies
   - If a modernization reduces readability, skip it

## Output Format

For each modernization:
- File and location
- What was modernized (before → after)
- Why the modern version is better

Summary: Total files updated, types of modernizations applied.
