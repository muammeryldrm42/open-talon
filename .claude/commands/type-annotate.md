Add or improve type annotations in the codebase.

Target: $ARGUMENTS (file path or directory)

## Instructions

1. **Detect the type system**:
   - TypeScript (tsconfig.json)
   - Python type hints (mypy, pyright, pytype)
   - Rust (already strongly typed - focus on generics/traits)
   - Go (interfaces and type assertions)
   - JSDoc for JavaScript projects

2. **Analyze existing types**:
   - Find functions/methods without type annotations
   - Find `any` types that can be narrowed
   - Find implicit `any` from missing annotations
   - Find inconsistent typing patterns

3. **Add/improve types**:

### Function Signatures
- Add parameter types
- Add return types
- Add generic constraints where applicable
- Type callback parameters

### Variables & Constants
- Type complex object literals
- Type array/collection contents
- Add const assertions where appropriate

### Interfaces & Types
- Create interfaces for repeated object shapes
- Create type aliases for unions and complex types
- Create enums for string literal unions
- Add generic type parameters where reusable

### Advanced Types
- Discriminated unions for state management
- Mapped types for transformations
- Conditional types where applicable
- Utility types (Partial, Required, Pick, Omit, Record)

4. **Validate types**:
   - Run the type checker (tsc, mypy, etc.)
   - Fix any type errors introduced
   - Ensure no runtime behavior changes

### Rules
- Don't use `any` unless absolutely necessary
- Prefer `unknown` over `any` for unknown types
- Use strict mode settings
- Don't over-type obvious inferences
- Keep types close to where they're used
- Export types that are part of the public API

## Output Format

For each file:
- Types added/improved
- Type errors fixed
- Remaining type issues that need manual review

Summary: Total annotations added, type coverage improvement.
