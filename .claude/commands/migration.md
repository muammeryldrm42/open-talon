Generate database or code migration scripts.

Target: $ARGUMENTS (describe the migration, e.g., "add user_role column to users table", "upgrade React 17 to 18")

## Instructions

### Database Migrations

1. **Detect the ORM/migration tool**:
   - Prisma, Drizzle, Knex, TypeORM, Sequelize (JS/TS)
   - Alembic, Django migrations, SQLAlchemy (Python)
   - Diesel, SeaORM (Rust)
   - GORM, golang-migrate (Go)
   - Raw SQL migrations

2. **Generate the migration**:
   - Up migration (apply changes)
   - Down migration (rollback changes)
   - Data migrations if needed (not just schema)
   - Seed data updates if applicable

3. **Best practices**:
   - Make migrations reversible
   - Handle large tables (batch updates, no locks)
   - Add indexes concurrently where supported
   - Consider zero-downtime deployment (additive first, then remove)
   - Set default values for new non-nullable columns
   - Add constraints after data is migrated

### Code/Framework Migrations

1. **Analyze the migration scope**:
   - Breaking API changes between versions
   - Deprecated features to replace
   - New patterns to adopt
   - Configuration changes needed

2. **Create a migration plan**:
   - Step-by-step changes ordered by dependency
   - Codemods or find-and-replace patterns
   - Manual changes that need review
   - Testing strategy for the migration

3. **Apply changes**:
   - Update package versions
   - Apply breaking change fixes
   - Update imports and API usage
   - Update configuration files
   - Update tests

## Output Format

### Migration Plan
- Summary of changes
- Prerequisites
- Estimated risk level
- Rollback strategy

### Generated Files
- Migration files with timestamps
- Up and down scripts
- Data migration scripts (if needed)

### Post-Migration
- Verification steps
- Tests to run
- Monitoring to watch
