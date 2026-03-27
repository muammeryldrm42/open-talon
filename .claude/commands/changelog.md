Generate a changelog from git history.

Target: $ARGUMENTS (version range, e.g., "v1.0.0..v1.1.0" or "last 2 weeks")

## Instructions

1. **Get the git history** for the specified range:
   - If version range: `git log v1.0.0..v1.1.0`
   - If time range: `git log --since="2 weeks ago"`
   - If empty: changes since last tag (`git log $(git describe --tags --abbrev=0)..HEAD`)

2. **Categorize commits** using conventional commit prefixes or smart detection:
   - **Added**: New features (feat:, feature, add, implement)
   - **Changed**: Changes to existing functionality (change, update, modify, refactor)
   - **Deprecated**: Soon-to-be removed features
   - **Removed**: Removed features (remove, delete, drop)
   - **Fixed**: Bug fixes (fix:, bugfix, patch, resolve)
   - **Security**: Security fixes (security, vuln, CVE)
   - **Performance**: Performance improvements (perf:, optimize, speed)
   - **Documentation**: Doc changes (docs:, document, readme)
   - **Infrastructure**: CI/CD, build, tooling (ci:, build:, chore:)

3. **For each entry**:
   - Write a clear, user-facing description (not the raw commit message)
   - Include relevant PR/issue numbers if available
   - Group related commits into single entries
   - Skip merge commits and trivial changes

4. **Format** following Keep a Changelog conventions

## Output Format

```markdown
# Changelog

## [Version] - YYYY-MM-DD

### Added
- Description of new feature (#PR)

### Changed
- Description of change (#PR)

### Fixed
- Description of bug fix (#PR)

### Security
- Description of security fix (#PR)
```

Also provide a summary paragraph suitable for release announcements.
