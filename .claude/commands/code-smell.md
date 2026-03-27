Detect anti-patterns, code smells, and technical debt in the codebase.

Target: $ARGUMENTS (if empty, analyze recently changed files)

## Instructions

Analyze the code for the following smells and anti-patterns:

### Structural Smells
- **God Class/Module**: Classes or modules doing too much (>300 lines, >10 methods)
- **Long Method**: Functions exceeding 30-40 lines
- **Long Parameter List**: Functions with more than 4 parameters
- **Feature Envy**: Methods that use more data from other classes than their own
- **Data Clumps**: Groups of variables that appear together repeatedly
- **Primitive Obsession**: Using primitives instead of small objects (e.g., string for email)
- **Shotgun Surgery**: A change requires modifying many different classes

### Code Quality Smells
- **Duplicated Code**: Similar logic in multiple places
- **Dead Code**: Unreachable code, unused functions, commented-out code
- **Magic Numbers/Strings**: Hardcoded values without named constants
- **Deep Nesting**: More than 3 levels of indentation
- **Complex Conditionals**: Boolean expressions that are hard to understand
- **Inconsistent Naming**: Mixed conventions (camelCase/snake_case/etc.)

### Architecture Smells
- **Circular Dependencies**: Modules that depend on each other
- **Inappropriate Intimacy**: Classes that know too much about each other's internals
- **Leaky Abstractions**: Implementation details exposed through interfaces
- **Missing Abstraction**: Raw data manipulation instead of domain objects
- **Speculative Generality**: Unused abstractions built "just in case"

### Maintainability
- **High Coupling**: Tight dependencies between modules
- **Low Cohesion**: Classes with unrelated responsibilities
- **Missing Error Handling**: Operations that can fail without try/catch
- **Inconsistent Error Handling**: Mix of exceptions, error codes, and null returns

## Output Format

For each smell found:
- **Smell**: Name and category
- **Location**: File:line(s)
- **Severity**: High / Medium / Low
- **Description**: Why this is problematic
- **Suggested Fix**: How to refactor it

End with:
- Technical debt score (A-F)
- Top 5 priority refactoring tasks
- Estimated effort for each fix
