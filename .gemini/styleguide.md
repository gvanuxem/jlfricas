# Code Review Style Guide: jlFriCAS

Focus code reviews on cross-language safety (C ↔ Common Lisp ↔ Julia ↔ SPAD), portability, and performance. Flag potential segfaults, memory leaks, or ABI mismatches immediately.

## 1. C & `libjulia` Embedding Rules
- **GC Safety (Critical):** Every `jl_value_t*` allocated or returned from Julia C API calls (`jl_call*`, `jl_box_*`, `jl_new_*`) MUST be rooted via `JL_GC_PUSH*` / `JL_GC_POP` before any subsequent Julia allocation, or stored in a Julia-side `IdDict` reference table before returning to Lisp/SPAD.
- **Exception Handling:** Check `jl_exception_occurred()` after fallible Julia C API calls; never allow an unhandled Julia exception to unwind across the Lisp FFI boundary.
- **Performance:** Reject new `jl_eval_string` calls on hot numerical paths where direct C-level `jl_call*` with cached `jl_function_t*` pointers can be used instead.
- **Portability:** Ensure strict C99/C11 compliance compatible with GCC, Clang, and MinGW-w64 (Windows). Watch for `long` vs `int64_t` / `size_t` mismatches on 64-bit Windows (LLP64 vs LP64).

## 2. Common Lisp & Boot FFI Rules
- **Lisp Parity:** Any change to `#+:sbcl` (`sb-alien`) FFI bindings MUST have an equivalent update in `#+:openmcl` (`ccl:external-call`), or explicitly document why a feature is Lisp-specific.
- **Memory Pinning:** Verify that raw Lisp arrays passed by pointer to C/Julia are properly pinned (`sb-sys:with-pinned-objects` on SBCL, or equivalent) for the entire duration of the foreign call.
- **Boot Syntax:** When reviewing `.boot` files, enforce valid FriCAS Boot indentation and avoid introducing raw Lisp macros that break Boot compilation.

## 3. SPAD Algebra & MCP Packages (`.spad`)
- **Documentation:** Every new or modified exported operation in a category, domain, or package MUST include a `++` docstring (required for HyperDoc and `fricas-vscode` hover/MCP introspection).
- **Type Safety & Coercions:** Prefer explicit typed signatures over `None` or untyped `Any` escapes; verify `coerce` and `OutputForm` formatting handle edge cases (empty matrices, NaN/Inf from Julia).
- **Ecosystem Compatibility:** Flag changes to MCP JSON/RPC payloads, REPL prompts, or error formatting that could break `fricas-vscode`.

## 4. Autotools & CI (`configure.ac`, `Makefile.in`)
- Never hardcode `.so`, `/usr/local`, or Unix-only shell assumptions; preserve Linux, macOS (`arm64`/`x86_64`), and Windows (MSYS2/MinGW) compatibility.

## Review Tone & Format
- Be direct, technical, and concise. Skip praise; highlight subtle memory, FFI, or portability bugs first.
