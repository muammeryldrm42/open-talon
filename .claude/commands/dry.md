Find code duplication and extract shared logic (Don't Repeat Yourself).

Target: $ARGUMENTS (if empty, scan entire project)

## Instructions

1. **Scan for duplication**:

### Exact Duplicates
- Identical code blocks (3+ lines) appearing multiple times
- Copy-pasted functions with no modifications
- Repeated import blocks

### Similar Code (Near Duplicates)
- Functions with same structure but different variable names
- Similar logic with slight variations (could be parameterized)
- Repeated patterns (e.g., similar API handlers, similar form validations)

### Structural Duplicates
- Same algorithm implemented differently in multiple places
- Multiple implementations of the same business rule
- Repeated error handling patterns
- Similar database query patterns

2. **For each duplication found**:
   - Identify all occurrences
   - Determine the best extraction strategy:
     - **Extract function**: For repeated logic
     - **Extract constant**: For repeated values
     - **Extract component**: For repeated UI patterns
     - **Extract hook/mixin**: For repeated stateful logic
     - **Extract middleware**: For repeated request handling
     - **Extract base class/trait**: For shared behavior across classes
     - **Use generics**: For type-only variations

3. **Apply DRY refactoring**:
   - Create the shared abstraction
   - Replace all occurrences with calls to the shared code
   - Ensure all tests still pass
   - Place shared code in a logical location

4. **Rules**:
   - Don't extract if there are only 2 occurrences and they might diverge
   - Don't create abstractions that are harder to understand than the duplication
   - Rule of three: extract on the third occurrence
   - Keep the abstraction at the right level (don't over-generalize)

## Output Format

### Duplications Found

For each:
- **Type**: Exact / Similar / Structural
- **Occurrences**: Files and line numbers
- **Lines duplicated**: Count
- **Extraction strategy**: What to create

### Refactoring Applied
- What was extracted and where it was placed
- Files modified
- Lines saved

### Summary
- Total duplications found
- Total lines of duplication
- Duplications fixed
- Lines saved after refactoring
