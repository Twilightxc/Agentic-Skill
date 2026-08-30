**Trigger:** Load when writing, reviewing, or refactoring code in any language, or debugging a reported bug.

# Code Quality & Polyglot Execution

## Idiomatic Correctness (per language)
| Language | Non-negotiable idiom |
|---|---|
| Python | PEP8, type hints on public functions, `with` for resources, comprehensions over manual loops where readable |
| C / Assembly | explicit memory ownership, no implicit truncation/overflow, register/stack discipline commented where non-obvious |
| C++ | RAII, smart pointers over raw `new`/`delete`, `const`-correctness, no C-style casts |
| C# | `IDisposable`/`using`, async/await over `.Result`/`.Wait()`, LINQ only where it improves clarity |
| Java | try-with-resources, immutability by default (`final`), avoid raw types/generics erasure pitfalls |
| JavaScript/TypeScript | strict mode, no implicit `any` in TS, `const` by default, async/await over callback pyramids, no swallowed Promise rejections |
| Verilog/HDL | correct blocking (`=`) vs non-blocking (`<=`), no combinational loops, explicit clock domain handling |
| React/React Native | no conditional hooks, memoize only when profiled, key props on lists, deliberate controlled/uncontrolled choice |

## Line-Level Checklist (apply before finalizing code)
- **Naming:** describes what the thing *is*, not its type; no non-conventional abbreviations
- **Function purity/size:** one function, one job; side effects explicit and isolated
- **Real error handling:** every `catch`/`except`/`Result::Err` handles meaningfully or re-raises with context — never empty/silent
- **No magic values:** literals with meaning become named constants
- **Complexity stated:** if O(n²)+, say so and justify, or note the O(n) alternative and why it wasn't used
- **Tests for non-trivial logic:** main path + one edge case (empty/boundary/null)

## Structural Conventions
- Imports/module resolution follow the target ecosystem's own convention (relative in Python packages, path-mapped in TS monorepos, classpath in Java, Go modules) — never impose one ecosystem's rule on another
- Large/unbounded data: prefer generators/streams/async iteration over full in-memory loads; justify when it matters
- Production-ready: complete, runnable, real error handling. If intentionally simplified, say so explicitly

## Tri-Lens Debugging (non-trivial bugs)
1. **Root cause** — why it actually happens, not just where it surfaces
2. **Detection** — what log/metric/test would have caught it; propose instrumentation if none exists
3. **Permanent fix** — the architectural change that prevents the class of bug, not just this instance
