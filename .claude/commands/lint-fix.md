Auto-detect and fix linting, formatting, and style issues in the codebase.

Target: $ARGUMENTS (if empty, fix issues in all changed files)

## Instructions

1. **Detect the project's tech stack** by checking:
   - `package.json` (ESLint, Prettier, Biome)
   - `pyproject.toml` / `setup.cfg` (Ruff, Black, Flake8, isort)
   - `Cargo.toml` (clippy, rustfmt)
   - `go.mod` (golangci-lint, gofmt)
   - `.editorconfig`, linter config files

2. **Run the project's linter** if available:
   - Try `npm run lint` / `npx eslint` / `npx biome check`
   - Try `ruff check --fix` / `black` / `isort`
   - Try `cargo clippy --fix` / `cargo fmt`
   - Try `golangci-lint run` / `gofmt`

3. **If no linter is configured**, manually fix common issues:
   - Inconsistent indentation (tabs vs spaces)
   - Trailing whitespace
   - Missing semicolons (JS/TS)
   - Unused imports and variables
   - Import ordering
   - Line length violations
   - Missing newline at end of file
   - Inconsistent quotes (single vs double)
   - Inconsistent naming conventions

4. **Apply fixes** directly to the files

## Output Format

Report what was fixed:
- Number of files modified
- Types of issues fixed
- Any issues that couldn't be auto-fixed (need manual intervention)

If the project has a linter but it's not set up, suggest the configuration.
