Analyze and document the system architecture of this project.

Target: $ARGUMENTS (if empty, analyze the entire project)

## Instructions

1. **Scan the project structure**:
   - Directory layout and organization pattern (feature-based, layer-based, etc.)
   - Entry points (main files, index files, route definitions)
   - Configuration files and their purposes
   - Build system and tooling

2. **Identify architectural patterns**:
   - MVC, MVVM, Clean Architecture, Hexagonal, etc.
   - Microservices vs monolith
   - Event-driven, CQRS, Saga patterns
   - API patterns (REST, GraphQL, gRPC, tRPC)

3. **Map the component structure**:
   - Core modules and their responsibilities
   - Service layer and business logic location
   - Data access layer (ORM, repositories, queries)
   - External integrations (APIs, databases, message queues)
   - Shared utilities and common code

4. **Analyze data flow**:
   - Request lifecycle (from entry to response)
   - Data models and relationships
   - State management approach
   - Caching strategy
   - Background job processing

5. **Assess architecture quality**:
   - Separation of concerns
   - Dependency direction (clean dependency rule)
   - Coupling between modules
   - Scalability considerations
   - Testing strategy alignment

## Output Format

### Architecture Overview
- Brief description of the system
- Tech stack summary
- Architecture style/pattern

### Component Diagram (ASCII)
```
[Component A] --> [Component B] --> [Database]
      |                 |
      v                 v
[Component C]    [External API]
```

### Module Breakdown
For each major module:
- Purpose
- Key files
- Dependencies (what it imports)
- Dependents (what imports it)
- Public API surface

### Data Flow
- Request lifecycle diagram
- Key data transformations
- State management flow

### Assessment
- Strengths of current architecture
- Areas for improvement
- Scalability bottlenecks
- Recommended refactoring priorities
