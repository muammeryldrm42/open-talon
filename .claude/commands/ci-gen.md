Generate CI/CD pipeline configuration for this project.

Target: $ARGUMENTS (platform: "github", "gitlab", "circleci", or auto-detect)

## Instructions

1. **Detect the project's needs**:
   - Language and framework
   - Package manager (npm, pip, cargo, go mod)
   - Test framework and commands
   - Build commands
   - Linting/formatting tools
   - Existing CI configuration

2. **Generate CI pipeline** with these stages:

### Install & Cache
- Install dependencies
- Cache node_modules, pip cache, cargo cache, etc.
- Use lock files for cache keys

### Lint & Format
- Run linter (ESLint, Ruff, clippy, golangci-lint)
- Run formatter check (Prettier, Black, rustfmt, gofmt)
- Run type checker (tsc, mypy, pyright)

### Test
- Run unit tests with coverage
- Run integration tests (if present)
- Upload coverage reports
- Fail if coverage drops below threshold

### Build
- Build the project
- Verify build output
- Build Docker image (if Dockerfile exists)

### Security
- Run dependency audit (npm audit, safety check, cargo audit)
- Run SAST if available
- Check for secrets in code

### Deploy (optional)
- Deploy to staging on PR merge
- Deploy to production on release tag
- Include manual approval gates

3. **Platform-specific optimizations**:

#### GitHub Actions
- Use matrix strategy for multiple versions
- Use concurrency groups to cancel outdated runs
- Use path filters to skip irrelevant changes
- Cache with actions/cache

#### GitLab CI
- Use stages and needs for parallelism
- Use rules for conditional execution
- Use artifacts for passing between stages

4. **Generate configuration files**

## Output Format

Create the CI configuration file(s):
- GitHub: `.github/workflows/ci.yml`
- GitLab: `.gitlab-ci.yml`
- CircleCI: `.circleci/config.yml`

Include inline comments explaining each step and any required secrets/variables.
