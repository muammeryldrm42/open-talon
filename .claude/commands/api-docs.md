Generate API documentation from the codebase.

Target: $ARGUMENTS (if empty, document all API endpoints)

## Instructions

1. **Detect the API framework**:
   - Express, Fastify, Hono, Next.js API routes (JS/TS)
   - FastAPI, Flask, Django REST (Python)
   - Gin, Echo, Fiber (Go)
   - Actix, Axum, Rocket (Rust)
   - Spring Boot (Java)

2. **Scan for API endpoints**:
   - Route definitions and handlers
   - Middleware (auth, validation, rate limiting)
   - Request/response types and schemas
   - Query parameters, path parameters, body schemas
   - Headers and authentication requirements

3. **For each endpoint, document**:
   - HTTP method and path
   - Description of what it does
   - Authentication requirements
   - Request parameters (path, query, body) with types
   - Request body schema with examples
   - Response schema with examples for each status code
   - Error responses and codes
   - Rate limiting info if applicable

4. **Generate documentation** in the requested format:
   - Default: Markdown API reference
   - If OpenAPI/Swagger detected: Update the spec file
   - Include example requests (curl, fetch, or httpie)

## Output Format

### API Reference

For each endpoint:

```
### METHOD /path

Description of the endpoint.

**Auth**: Required / Public
**Rate Limit**: X requests/minute

**Parameters**:
| Name | In | Type | Required | Description |
|------|------|------|----------|-------------|

**Request Body**:
(JSON schema with example)

**Responses**:
- 200: Success (with example)
- 400: Validation error
- 401: Unauthorized
- 404: Not found

**Example**:
(curl command)
```

End with: Table of contents, authentication overview, and common error format.
