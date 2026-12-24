# Code Review Style Guide: jlFriCAS

Focus code reviews on cross-language safety (C ↔ Common Lisp ↔ Julia ↔ SPAD), portability, and performance. Flag potential segfaults, memory leaks, or ABI mismatches immediately.

## 1. C & `libjulia` Embedding Rules (`src/lib/julia_wrap.c`)
- **GC Safety (Critical):** Every `jl_value_t*` allocated or returned from Julia C API calls (`jl_call*`, `jl_box_*`, `jl_new_*`, `jl_ptr_to_array*`) MUST be rooted via `JL_GC_PUSH*` / `JL_GC_POP` across any subsequent Julia allocation or call, or stored in `Main.refs` (`IdDict{Int64, Any}` — wrapping immutables in `Base.RefValue{Any}`) before returning to Lisp/SPAD.
- **Exception Handling:** Check `jl_exception_occurred()` and clear with `jl_exception_clear()` (e.g. `JL_CHECK_EXCEPT` / `JL_CHECK_EXCEPT_POP`) after fallible Julia C API calls; never allow an unhandled Julia exception to unwind across the Lisp FFI boundary.
- **Performance:** Reject new `jl_eval_string` calls on hot numerical paths where direct C-level `jl_call*` with cached `jl_value_t*` pointers (`jl_get_function`) or unboxed transfers can be used instead.
- **Portability:** Ensure strict C99/C11 compliance compatible with GCC, Clang, and MinGW-w64 (Windows). Watch for `long` vs `int64_t` / `size_t` mismatches on 64-bit Windows (LLP64 vs LP64).

## 2. Common Lisp, MCP & Boot FFI Rules (`src/lisp/*.lisp`, `.boot`)
- **Lisp Parity:** Any change to `#+:sbcl` (`sb-alien`, `julia_sbcl.lisp`) FFI bindings MUST have an equivalent update in `#+:openmcl` (`ccl:external-call`, `julia_ccl.lisp`), or explicitly document why a feature is Lisp-specific. Note that `fricas-foreign-call` `long` maps to 64-bit signed (`sb-alien::integer` / `:signed-doubleword`), matching C `int64_t`.
- **Memory Pinning:** Verify that raw Lisp arrays passed by pointer to C/Julia are properly pinned (`sb-sys:with-pinned-objects` on SBCL, `ccl:with-pointer-to-ivector` on CCL) for the entire duration of the foreign call.
- **Boot Syntax:** When reviewing `.boot` files, enforce valid FriCAS Boot indentation and avoid introducing raw Lisp macros that break Boot compilation.
- **Ecosystem Compatibility (MCP):** Flag changes in `src/lisp/mcp.lisp` (`FRICAS-MCP`) or REPL prompts/error formatting that change JSON-RPC payloads or could break `fricas-vscode`.

## 3. SPAD Algebra (`src/algebra/*.spad`)
- **Documentation:** Every new or modified exported operation in a category, domain, or package MUST include a `++` docstring (required for HyperDoc, doc generators, and `fricas-vscode` hover/MCP introspection via `sdoc.spad`).
- **Type Safety & Coercions:** Prefer explicit typed signatures over `None` or untyped `Any` escapes; verify `coerce` and `OutputForm` formatting handle edge cases (empty matrices, NaN/Inf from Julia).

## 4. Build System & CI (`configure.ac`, `Makefile.in`, `.github/workflows/`)
- Preserve Autoconf + GNU `Makefile.in` portability across Linux (`x86_64`, `arm64`), macOS (`x86_64`, `arm64`), and Windows (MSYS2/MinGW-w64).
- Do not hardcode `/usr/local` or Linux-only shell/toolchain assumptions. Note that FriCAS's own wrapper libraries (`libspad.so`, `gmp_wrap.so`, `julia_wrap.so`) intentionally keep the `.so` suffix on all platforms, while external system libraries (e.g. `GMP_EXT` for `libgmp`) must handle `.so`/`.dylib`/`.dll`.

## Review Tone & Format
- Be direct, technical, and concise. Skip praise; highlight subtle memory, FFI, or portability bugs first.
