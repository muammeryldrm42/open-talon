Validate the development environment setup and identify issues.

Target: $ARGUMENTS (specific area to check, or empty for full check)

## Instructions

1. **Check runtime and tools**:
   - Language runtime version (Node, Python, Rust, Go, Java)
   - Package manager version and state
   - Required CLI tools (git, docker, kubectl, etc.)
   - Editor/IDE configuration files

2. **Check dependencies**:
   - Are dependencies installed? (node_modules, venv, etc.)
   - Are lock files in sync with manifests?
   - Are there peer dependency warnings?
   - Are there deprecated packages?

3. **Check configuration**:
   - Required environment variables (from .env.example, README, or code)
   - Missing .env file or missing required values
   - Config file validity (JSON, YAML, TOML syntax)
   - Database connection settings
   - API keys and service URLs

4. **Check project health**:
   - Does the project build successfully?
   - Do tests pass?
   - Does the linter pass?
   - Are git hooks installed (husky, pre-commit)?

5. **Check common issues**:
   - Wrong Node/Python version (check .nvmrc, .python-version, engines field)
   - Missing native dependencies (build tools, SSL, etc.)
   - Port conflicts
   - File permission issues
   - Path issues (spaces in path, Windows vs Unix paths)

## Output Format

### Environment Status

| Check | Status | Details |
|-------|--------|---------|
| Runtime | OK/WARN/FAIL | version info |
| Dependencies | OK/WARN/FAIL | details |
| Config | OK/WARN/FAIL | details |
| Build | OK/WARN/FAIL | details |
| Tests | OK/WARN/FAIL | details |

### Issues Found
For each issue:
- What's wrong
- How to fix it (exact command)
- Priority (blocker / warning / info)

### Quick Fix Script
Generate a script that fixes all auto-fixable issues.
