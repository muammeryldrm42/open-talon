Generate release notes for a new version.

Target: $ARGUMENTS (version number or range, e.g., "v2.0.0" or "v1.5.0..v2.0.0")

## Instructions

1. **Determine the release scope**:
   - If version given: find commits since last tag to this version
   - If range given: use that range
   - If empty: commits since the last tag

2. **Gather release information**:
   - All commits in the range
   - All PRs merged (from commit messages)
   - All contributors (from git log)
   - Breaking changes
   - New dependencies added/removed
   - Migration requirements

3. **Write release notes** with these sections:

### Highlights
- Top 3-5 most impactful changes in plain language
- What users will notice/benefit from

### Breaking Changes (if any)
- What changed
- Migration guide for each breaking change
- Before/after code examples

### New Features
- Feature name and description
- Usage example or link to docs

### Improvements
- Performance improvements with metrics if available
- UX improvements
- Developer experience improvements

### Bug Fixes
- What was broken and how it's fixed
- Issue references

### Security
- Security fixes (without exposing vulnerability details before patch)
- Upgrade recommendations

### Dependencies
- New dependencies and why
- Major dependency upgrades
- Removed dependencies

### Contributors
- List of contributors for this release
- Special thanks/acknowledgments

## Output Format

Professional release notes in Markdown, suitable for:
- GitHub Releases page
- Blog post announcement
- Newsletter/email update

Include both a short summary (for social media) and full detailed notes.
