# Open Talon

**The ultimate collection of Claude Code skills for developers.**

> Supercharge your Claude Code workflow with 25+ battle-tested slash commands.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## What is Open Talon?

Open Talon is a curated, open-source collection of powerful Claude Code slash commands (skills) that make your development workflow faster, smarter, and more productive. Each skill is a carefully crafted prompt template that leverages Claude's capabilities for real-world software engineering tasks.

## Quick Install

```bash
# Clone to your project
git clone https://github.com/muammeryldrm42/open-talon.git

# Copy skills to your project
cp -r open-talon/.claude/commands/ .claude/commands/

# Or install globally for all projects
cp -r open-talon/.claude/commands/ ~/.claude/commands/
```

Or use the install script:

```bash
curl -fsSL https://raw.githubusercontent.com/muammeryldrm42/open-talon/main/install.sh | bash
```

## Available Skills

### Code Quality & Review

| Skill | Command | Description |
|-------|---------|-------------|
| Code Review | `/review` | Deep code review with bug detection, security analysis, and improvement suggestions |
| Security Audit | `/security-audit` | OWASP Top 10 vulnerability scanning and security best practices |
| Lint Fix | `/lint-fix` | Auto-detect and fix linting/formatting issues |
| Code Smell | `/code-smell` | Detect anti-patterns, code smells, and technical debt |
| Dead Code | `/dead-code` | Find and remove unused code, imports, and variables |

### Testing

| Skill | Command | Description |
|-------|---------|-------------|
| Test Generator | `/test-gen` | Generate comprehensive unit, integration, and e2e tests |
| Coverage Boost | `/coverage-boost` | Analyze coverage gaps and generate missing tests |
| Test Fix | `/test-fix` | Debug and fix failing tests |
| Snapshot Update | `/snapshot-update` | Intelligently update test snapshots |

### Documentation

| Skill | Command | Description |
|-------|---------|-------------|
| API Docs | `/api-docs` | Generate OpenAPI/Swagger documentation from code |
| Explain | `/explain` | Explain complex code in plain language |
| Architecture | `/architecture` | Analyze and document system architecture |
| Changelog | `/changelog` | Generate changelogs from git history |
| README Gen | `/readme-gen` | Generate or update README files |

### Git & Version Control

| Skill | Command | Description |
|-------|---------|-------------|
| Smart Commit | `/smart-commit` | Generate semantic, conventional commit messages |
| PR Description | `/pr-describe` | Generate detailed PR descriptions with context |
| Release Notes | `/release-notes` | Generate release notes from commits |
| Git Undo | `/git-undo` | Safely undo git operations with guidance |
| Branch Cleanup | `/branch-cleanup` | Find and clean up stale/merged branches |

### Refactoring & Optimization

| Skill | Command | Description |
|-------|---------|-------------|
| Refactor | `/refactor` | Intelligent code refactoring with best practices |
| Optimize | `/optimize` | Performance optimization with benchmarks |
| Modernize | `/modernize` | Upgrade code to modern language features |
| Type Annotate | `/type-annotate` | Add or improve type annotations |
| DRY | `/dry` | Find code duplication and extract shared logic |

### DevOps & Infrastructure

| Skill | Command | Description |
|-------|---------|-------------|
| Docker Gen | `/docker-gen` | Generate Dockerfiles and docker-compose configs |
| CI Gen | `/ci-gen` | Generate CI/CD pipeline configurations |
| Env Check | `/env-check` | Validate environment setup and dependencies |
| Dep Audit | `/dep-audit` | Audit dependencies for vulnerabilities and updates |
| Migration | `/migration` | Generate database or code migration scripts |

## Usage

After installing, use any skill in Claude Code by typing the slash command:

```
> /review src/api/handlers.ts
> /test-gen src/utils/parser.py
> /security-audit
> /smart-commit
> /explain src/core/engine.rs
```

Most skills accept an optional file path or argument. Without arguments, they operate on the current context or entire project.

## Skill Arguments

Skills support `$ARGUMENTS` for dynamic input:

```
> /refactor src/legacy/old_module.py
> /optimize --focus memory src/data/processor.ts
> /explain src/algorithms/graph.cpp
```

## Project Structure

```
open-talon/
├── .claude/
│   └── commands/
│       ├── review.md              # Code review
│       ├── security-audit.md      # Security scanning
│       ├── lint-fix.md            # Lint auto-fix
│       ├── code-smell.md          # Code smell detection
│       ├── dead-code.md           # Dead code removal
│       ├── test-gen.md            # Test generation
│       ├── coverage-boost.md      # Coverage improvement
│       ├── test-fix.md            # Test debugging
│       ├── snapshot-update.md     # Snapshot management
│       ├── api-docs.md            # API documentation
│       ├── explain.md             # Code explanation
│       ├── architecture.md        # Architecture docs
│       ├── changelog.md           # Changelog generation
│       ├── readme-gen.md          # README generation
│       ├── smart-commit.md        # Smart commits
│       ├── pr-describe.md         # PR descriptions
│       ├── release-notes.md       # Release notes
│       ├── git-undo.md            # Safe git undo
│       ├── branch-cleanup.md      # Branch management
│       ├── refactor.md            # Code refactoring
│       ├── optimize.md            # Performance optimization
│       ├── modernize.md           # Code modernization
│       ├── type-annotate.md       # Type annotations
│       ├── dry.md                 # DRY principle
│       ├── docker-gen.md          # Docker generation
│       ├── ci-gen.md              # CI/CD generation
│       ├── env-check.md           # Environment validation
│       ├── dep-audit.md           # Dependency audit
│       └── migration.md           # Migration scripts
├── install.sh
├── LICENSE
└── README.md
```

## Contributing

We welcome contributions! To add a new skill:

1. Fork this repository
2. Create a new `.md` file in `.claude/commands/`
3. Follow the skill template format (see existing skills for examples)
4. Submit a PR with a description of your skill

### Skill Template

```markdown
Your skill prompt here. Use $ARGUMENTS for dynamic input.

## Instructions
Clear, detailed instructions for Claude...

## Output Format
What the output should look like...
```

## Why Open Talon?

- **25+ Production-Ready Skills** - Not toy examples, real workflows used daily
- **Zero Config** - Copy and use, no setup required
- **Community Driven** - Skills built by developers, for developers
- **Works Everywhere** - CLI, VS Code, JetBrains, Web - anywhere Claude Code runs
- **Customizable** - Fork, modify, and create your own skills

## License

MIT License - see [LICENSE](LICENSE) for details.

## Star History

If you find Open Talon useful, please give it a star! It helps others discover it and motivates us to keep improving.

---

**Made with Claude Code** - Built by developers who use Claude Code every day.
