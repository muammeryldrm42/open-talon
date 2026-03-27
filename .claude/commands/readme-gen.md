Generate or update the README for this project.

Target: $ARGUMENTS (specific section to update, or empty for full README)

## Instructions

1. **Analyze the project**:
   - Read existing README if present
   - Detect tech stack from config files
   - Identify entry points and main functionality
   - Check for existing documentation
   - Read package.json/pyproject.toml/Cargo.toml for metadata

2. **Generate README sections**:

### Project Title & Badges
- Project name from package config
- Relevant badges (build status, version, license, coverage)

### Description
- What the project does (1-2 sentences)
- Key features as bullet points
- Who it's for

### Quick Start
- Prerequisites (Node.js version, Python version, etc.)
- Installation steps
- Minimal usage example that works

### Installation
- Package manager commands (npm, pip, cargo, etc.)
- Environment setup
- Configuration needed

### Usage
- Common use cases with code examples
- CLI commands if applicable
- API examples if applicable

### Configuration
- Environment variables
- Config file options
- Default values

### Development
- How to set up the dev environment
- How to run tests
- How to build
- Code style and linting

### API Reference (if applicable)
- Key endpoints or functions
- Link to full API docs

### Contributing
- How to contribute
- Code of conduct reference
- PR process

### License
- License type and link

3. **Match the project's tone and style** - formal for libraries, casual for tools

## Output Format

Complete README.md content in Markdown. If updating a specific section, only modify that section while preserving the rest.
