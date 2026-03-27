Perform a comprehensive security audit on the codebase or specified files.

Target: $ARGUMENTS (if empty, audit the entire project)

## Instructions

1. **Scan the target** for security vulnerabilities
2. **Check against OWASP Top 10** and common vulnerability patterns

### Vulnerability Categories

#### Injection
- SQL injection (raw queries, string concatenation)
- XSS (unescaped user input in HTML/templates)
- Command injection (shell exec with user input)
- Path traversal (file operations with user input)
- LDAP/XML/SSRF injection

#### Authentication & Session
- Weak password policies
- Missing rate limiting on auth endpoints
- Insecure session management
- Missing CSRF protection
- JWT misconfigurations (none algorithm, weak secrets)

#### Data Exposure
- Hardcoded secrets, API keys, passwords
- Sensitive data in logs
- PII without encryption
- Verbose error messages exposing internals
- Missing HTTPS enforcement

#### Access Control
- Missing authorization checks
- IDOR (Insecure Direct Object References)
- Privilege escalation paths
- Missing input validation

#### Configuration
- Debug mode in production
- Default credentials
- Overly permissive CORS
- Missing security headers
- Insecure cookie settings

#### Dependencies
- Known vulnerable packages (check package.json, requirements.txt, Cargo.toml, go.mod, etc.)
- Outdated dependencies with CVEs
- Unnecessary dependencies increasing attack surface

### File Patterns to Check
- `.env`, `.env.*` files for exposed secrets
- Config files for hardcoded credentials
- API route handlers for auth middleware
- Database queries for injection risks
- File upload handlers for unrestricted uploads
- Serialization/deserialization for unsafe patterns

## Output Format

### Security Report

**CRITICAL** (Exploitable vulnerabilities)
**HIGH** (Likely exploitable with some effort)
**MEDIUM** (Potential risk under certain conditions)
**LOW** (Best practice violations)
**INFO** (Observations and recommendations)

For each finding:
- **Vulnerability**: Name and CWE ID if applicable
- **Location**: File:line
- **Description**: What the vulnerability is
- **Impact**: What an attacker could do
- **Remediation**: How to fix it with code example
- **References**: Relevant OWASP/CWE links

End with an executive summary and prioritized remediation plan.
