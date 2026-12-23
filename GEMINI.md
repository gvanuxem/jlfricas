# Project Context: jlFriCAS

You are assisting in the development and maintenance of **jlFriCAS**, a fork of the **FriCAS** Computer Algebra System (CAS) that embeds **Julia** (`libjulia`) via a C wrapper and Common Lisp FFI, exposing Julia's numerical routines (BLAS, LAPACK, special functions, plotting, MCP server, etc.) and Julia objects directly inside FriCAS and SPAD.

## Multi-Layer Architecture & Domain Knowledge

jlFriCAS spans four tightly coupled layers. Always consider cross-layer impacts (memory management, GC safety, types, and ABI compatibility) when proposing changes:

1. **C Wrapper Layer (`libjulia` embedding):**
   - Embedded C wrapper bridging Common Lisp and Julia's C API (`julia.h`, `jl_init`, `jl_eval_string`, direct C-level `jl_call*` / `jl_box_*` / `jl_unbox_*` invocations).
   - **Performance principle:** Minimize string concatenation and `jl_eval_string` overhead by leveraging direct C-based calls, cached Julia function/module pointers (`jl_get_function`), and unboxed primitive transfers whenever possible.
2. **Common Lisp FFI & Runtime Layer:**
   - **Supported Lisps:** Primarily **SBCL** (`sb-alien`) and **Clozure CL / CCL** (`ccl:external-call`), plus compatibility with FriCAS's Boot/Lisp build system.
   - **GC & Pointer Safety:** Ensure Julia values (`jl_value_t*`) returned to Lisp/SPAD are properly rooted (`JL_GC_PUSH` / `JL_GC_POP` or stored in a Julia-side `IdDict`/reference table) so Julia's garbage collector does not sweep live objects held by FriCAS domains.
   - Handle Lisp-specific memory pinning when passing raw arrays/vectors between Lisp, C, and Julia.
3. **SPAD Algebra & FriCAS Domains/Packages (`.spad`):**
   - High-level strongly typed SPAD categories, domains, and packages wrapping Julia objects, arrays/matrices, numerical solvers, plotting, and MCP (Model Context Protocol) server capabilities (used by `fricas-vscode`).
   - Respect FriCAS SPAD conventions: `++` docstrings for HyperDoc/API documentation, clean category/domain signatures, coercive conversions (`coerce`, `convert`), and `OutputForm` formatting.
4. **Build System & Cross-Platform CI (`configure.ac`, `Makefile.in`, GitHub Actions):**
   - Autoconf / Automake build system detecting Julia headers/libraries (`julia-config.jl`), Lisp implementations (SBCL, CCL), and optional dependencies.
   - **Target Platforms:** Linux (`x86_64`, `arm64`), macOS (`arm64`, `x86_64`), and Windows (`x86_64` / MinGW/MSYS2).

## Coding Standards & Conventions

- **C (`src/.../*.c`, `*.h`):**
  - Write clean, portable C (C99/C11) compatible with GCC, Clang, and MinGW-w64 on Windows.
  - Check `jl_exception_occurred()` after Julia C API calls that can throw, and surface meaningful error states back to Lisp/SPAD rather than segfaulting.
  - Avoid unnecessary heap allocations and string formatting on hot numerical paths.
- **Common Lisp & Boot (`.lisp`, `.boot`):**
  - Keep SBCL and Clozure CL FFI definitions synchronized; isolate implementation-specific conditionals (`#+:sbcl`, `#+:openmcl`).
  - Maintain compatibility with FriCAS's Boot translator conventions when editing `.boot` files.
- **SPAD (`.spad`):**
  - Preserve strict static typing and clear domain parameterization.
  - Document every exported operation with standard `++` docstrings so documentation generators and IDE hover providers (`fricas-vscode`) extract clean help text.
  - Follow FriCAS naming conventions (CamelCase for types/constructors, camelCase for operations).
- **Build & Cross-Platform Portability:**
  - Never hardcode Linux-only shared library extensions (`.so` vs `.dylib` vs `.dll`) or path separators.
  - Ensure `configure.ac` changes remain compatible with standard Autoconf macros and cross-platform Julia installations.
