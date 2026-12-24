# Project Context: jlFriCAS

You are assisting in the development and maintenance of **jlFriCAS**, a fork of the **FriCAS** Computer Algebra System (CAS) that embeds **Julia** (`libjulia`) via a C wrapper and Common Lisp FFI, exposing Julia's numerical routines (BLAS, LAPACK, special functions, plotting, etc.) and Julia objects directly inside FriCAS and SPAD, alongside a Common Lisp MCP server for IDE integration.

## Multi-Layer Architecture & Domain Knowledge

jlFriCAS spans four tightly coupled layers. Always consider cross-layer impacts (memory management, GC safety, types, and ABI compatibility) when proposing changes:

1. **C Wrapper Layer (`src/lib/julia_wrap.c`, `libjulia` embedding):**
   - Embedded C wrapper bridging Common Lisp and Julia's C API (`julia.h`, `jl_init`, `jl_eval_string`, direct C-level `jl_call*` / `jl_box_*` / `jl_unbox_*` invocations).
   - **Performance principle:** Minimize string concatenation and `jl_eval_string` overhead by leveraging direct C-based calls, cached Julia function/module pointers (`jl_get_function`), and unboxed primitive transfers whenever possible.
2. **Common Lisp FFI & Runtime Layer (`src/lisp/julia*.lisp`, `src/lisp/mcp.lisp`):**
   - **Supported Lisps for Julia:** **SBCL** (`sb-alien`, `sb-concurrency`) and **Clozure CL / CCL** (`ccl:external-call`, `queues`) — `configure.ac` rejects other Lisp flavors when `--enable-julia` is set — plus compatibility with FriCAS's Boot/Lisp build system.
   - **GC & Pointer Safety:** Ensure Julia values (`jl_value_t*`) returned to Lisp/SPAD are properly rooted (`JL_GC_PUSH` / `JL_GC_POP` in C, and stored in Julia's `Main.refs` `IdDict{Int64, Any}` — wrapping immutables in `Base.RefValue{Any}` — with Lisp finalizers enqueueing freed IDs into `*jqueue*` for `jgc` cleanup) so Julia's garbage collector does not sweep live objects held by FriCAS domains.
   - Handle Lisp-specific memory pinning when passing raw arrays/vectors between Lisp, C, and Julia (`sb-sys:with-pinned-objects` on SBCL, `ccl:with-pointer-to-ivector` on CCL).
3. **SPAD Algebra & FriCAS Domains/Packages (`src/algebra/*.spad`):**
   - High-level strongly typed SPAD categories, domains, and packages wrapping Julia objects, arrays/matrices, linear algebra, special functions, Nemo/AbstractAlgebra objects, MathLink, Python, and plotting (`j*.spad`, `jn*.spad`), plus a thin SPAD control domain (`MCPSRV` in `mcp.spad`) for the Common Lisp MCP server (`FRICAS-MCP` in `src/lisp/mcp.lisp`, used by `fricas-vscode`).
   - Respect FriCAS SPAD conventions: `++` docstrings for HyperDoc/API documentation, clean category/domain signatures, coercive conversions (`coerce`, `convert`), and `OutputForm` formatting.
4. **Build System & Cross-Platform CI (`configure.ac`, `Makefile.in`, `.github/workflows/`):**
   - Autoconf + GNU `Makefile.in` build system (not Automake) detecting Julia headers/libraries (`julia-config.jl`), Lisp implementations (SBCL, CCL), and optional dependencies.
   - **Target Platforms:** Linux (`x86_64`, `arm64`), macOS (`x86_64`, plus `arm64` via manual `workflow_dispatch`), and Windows (`x86_64` / MinGW-w64/MSYS2).

## Coding Standards & Conventions

- **C (`src/.../*.c`, `*.h`):**
  - Write clean, portable C (C99/C11) compatible with GCC, Clang, and MinGW-w64 on Windows (note LLP64 where `long` is 32-bit on Windows; use `<inttypes.h>` / `int64_t` consistently).
  - Check `jl_exception_occurred()` after Julia C API calls that can throw, and surface meaningful error states back to Lisp/SPAD rather than segfaulting.
  - Avoid unnecessary heap allocations and string formatting on hot numerical paths.
- **Common Lisp & Boot (`.lisp`, `.boot`):**
  - Keep SBCL and Clozure CL FFI definitions synchronized (`julia_sbcl.lisp` / `julia_ccl.lisp`); isolate implementation-specific conditionals (`#+:sbcl`, `#+:openmcl`).
  - Maintain compatibility with FriCAS's Boot translator conventions when editing `.boot` files.
- **SPAD (`.spad`):**
  - Preserve strict static typing and clear domain parameterization.
  - Document every exported operation with standard `++` docstrings so documentation generators and IDE hover providers (`fricas-vscode`) extract clean help text.
  - Follow FriCAS naming conventions (CamelCase for types/constructors, camelCase for operations).
- **Build & Cross-Platform Portability:**
  - FriCAS's own wrapper shared libraries (`libspad.so`, `gmp_wrap.so`, `julia_wrap.so`) are loaded with the `.so` suffix across platforms (`src/lib/Makefile.in`, `src/interp/util.lisp`), whereas external system libraries (e.g. `GMP_EXT` for `libgmp`) must handle `.so` / `.dylib` / `.dll` and platform path separators properly.
  - Ensure `configure.ac` changes remain compatible with standard Autoconf macros and cross-platform Julia installations.
