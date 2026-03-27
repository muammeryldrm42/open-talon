Generate Dockerfile and docker-compose configuration for this project.

Target: $ARGUMENTS (options: "dockerfile", "compose", "both", or empty for both)

## Instructions

1. **Analyze the project**:
   - Detect language/framework from config files
   - Identify dependencies and build steps
   - Check for existing Docker files
   - Identify required services (database, cache, queue, etc.)
   - Check for environment variables needed

2. **Generate Dockerfile** following best practices:

### Multi-stage Build
- Use appropriate base image (alpine/slim variants)
- Separate build and runtime stages
- Install only production dependencies in final stage

### Layer Optimization
- Order layers from least to most frequently changed
- Copy dependency files first, then source code
- Use .dockerignore to exclude unnecessary files
- Combine RUN commands to reduce layers

### Security
- Don't run as root (create non-root user)
- Don't include secrets in the image
- Pin base image versions (not :latest)
- Scan for vulnerabilities

### Health Checks
- Add HEALTHCHECK instruction
- Use appropriate health check endpoint/command

3. **Generate docker-compose.yml** if needed:
   - App service with build context
   - Database service (PostgreSQL, MySQL, MongoDB, etc.)
   - Cache service (Redis, Memcached)
   - Message queue (RabbitMQ, Kafka) if detected
   - Volume mounts for persistence
   - Network configuration
   - Environment variables
   - Port mappings
   - Development overrides (hot reload, debug ports)

4. **Generate .dockerignore** if not present

## Output Format

Create the following files:
- `Dockerfile` (production-ready, multi-stage)
- `Dockerfile.dev` (development with hot reload)
- `docker-compose.yml` (full stack)
- `docker-compose.dev.yml` (development overrides)
- `.dockerignore`

Include comments explaining each section and any required environment variables.
