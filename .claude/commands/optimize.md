Analyze and optimize code for better performance.

Target: $ARGUMENTS (file path, function name, or "profile" to analyze the whole app)

## Instructions

1. **Profile the target code**:
   - Identify hot paths and bottlenecks
   - Analyze time complexity of algorithms
   - Check memory allocation patterns
   - Review I/O operations and network calls

2. **Check for common performance issues**:

### Algorithm & Data Structure
- Inefficient algorithms (O(n²) where O(n log n) possible)
- Wrong data structure (array search vs. set/map lookup)
- Unnecessary sorting or repeated iterations
- Missing indexing in database queries

### Memory
- Memory leaks (unclosed resources, growing caches, event listener accumulation)
- Excessive object creation in loops
- Large string concatenation (use builders/buffers)
- Unnecessary deep copies
- Holding references to unused objects

### I/O & Network
- N+1 query problem (batch database queries)
- Sequential API calls that can be parallelized
- Missing caching for repeated expensive operations
- Unbounded data fetching (missing pagination/limits)
- Missing connection pooling

### Concurrency
- Blocking operations in async context
- Thread contention and lock granularity
- Missing parallelization for CPU-bound work
- Inefficient batching strategies

### Language-Specific
- **JS/TS**: Bundle size, tree shaking, lazy loading, memoization, Web Workers
- **Python**: Generator vs list, C extensions, asyncio, multiprocessing
- **Rust**: Unnecessary clones, allocation in loops, iterator vs collect
- **Go**: Goroutine leaks, channel buffering, sync.Pool usage
- **SQL**: Missing indexes, full table scans, join optimization

3. **Apply optimizations**:
   - Start with the highest-impact, lowest-risk changes
   - Preserve correctness (add assertions/tests)
   - Comment on why the optimization was made
   - Quantify the expected improvement where possible

## Output Format

### Performance Analysis
- Identified bottlenecks with severity
- Current complexity analysis

### Optimizations Applied
For each optimization:
- What was changed
- Why it's faster (complexity before/after)
- Expected improvement (e.g., "O(n²) → O(n log n)")
- Trade-offs (if any)

### Recommendations
- Further optimizations that need benchmarking
- Caching strategies to consider
- Infrastructure-level improvements
