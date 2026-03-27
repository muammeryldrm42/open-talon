Audit project dependencies for security vulnerabilities, updates, and health.

Target: $ARGUMENTS (options: "security", "updates", "health", or empty for all)

## Instructions

1. **Detect package manager** and read dependency files:
   - npm/yarn/pnpm: package.json, package-lock.json
   - pip: requirements.txt, pyproject.toml, Pipfile
   - cargo: Cargo.toml, Cargo.lock
   - go: go.mod, go.sum
   - composer: composer.json
   - bundler: Gemfile, Gemfile.lock

2. **Security Audit**:
   - Run `npm audit` / `pip-audit` / `cargo audit` / `govulncheck`
   - Check for known CVEs in dependencies
   - Identify severity levels (critical, high, medium, low)
   - Check if fixes are available
   - Identify transitive vulnerable dependencies

3. **Update Analysis**:
   - Check for outdated packages
   - Categorize: patch, minor, major updates available
   - Identify breaking changes in major updates
   - Check changelogs for important updates
   - Flag dependencies that are no longer maintained

4. **Dependency Health**:
   - Check for deprecated packages
   - Identify unmaintained packages (no commits in 1+ year)
   - Find packages with low download counts (potential risk)
   - Check license compatibility
   - Identify unnecessary dependencies (unused or duplicated)
   - Check bundle size impact (for frontend deps)

5. **Generate recommendations**:
   - Priority-ordered update plan
   - Safe updates (patch/minor with no breaking changes)
   - Updates requiring code changes
   - Packages to replace with alternatives
   - Packages to remove

## Output Format

### Security Vulnerabilities
| Package | Version | Vulnerability | Severity | Fix Available |
|---------|---------|--------------|----------|---------------|

### Available Updates
| Package | Current | Latest | Type | Breaking |
|---------|---------|--------|------|----------|

### Health Issues
| Package | Issue | Recommendation |
|---------|-------|---------------|

### Action Plan
1. Immediate (security fixes)
2. Short-term (safe updates)
3. Planned (breaking updates with migration)
4. Consider (replacements and removals)
