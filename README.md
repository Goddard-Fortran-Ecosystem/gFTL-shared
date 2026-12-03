# gFTL-shared
Provides common gFTL containers of Fortran intrinsic types that are encountered frequently.

Starting with v1.3.0,  gFTL-shared now includes a new library based upon v2 versions of gFTL containers.   The release remains backward compatible; if users want to try the new style of containers they should link against GFTL_SHARED::gftl-shared2.    After a trial period, the v2 variants will become the default.  Projects that want to avoid upgrading can begin to link against GFTL_SHARED::gftl-shared1.    

See https://github.com/Goddard-Fortran-Ecosystem/gFTL   for more information about the v2 containers.

# Supported compilers

gFTL-shared follows the compiler policy of
[gFTL](https://github.com/Goddard-Fortran-Ecosystem/gFTL#supported-compilers),
which it builds on; the canonical text will be the GFE repository's
`COMPILER_SUPPORT.md`.

| Compiler | Tested (in CI) | Supported (in the window, not in CI) | Best effort |
|---|---|---|---|
| gfortran | 14, 15, 16 (Linux, macOS; Windows with 15) | | 13 (warns at configure) |
| Intel ifx | 2025.3 (Linux and Windows) | the other releases of the 3 most recent years (2024, 2025, 2026) | older releases |
| LLVM flang | 23 (Linux and macOS) | | older releases |
| NAG | | used internally only, so there is no window | |
| NVHPC | | | build only in CI (beta) |

* Dropping a compiler takes two releases: the first warns at configure
  time, the next one makes configure fail.  Use
  `-DGFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER=ON` to configure anyway.
* gfortran 12 and older are known-bad (gFTL's v2 container copies are
  wrong), so configure fails.
* ifort is no longer supported; use ifx.
* ifx 2026.1 is known-bad for gFTL and is not used in CI; configure does
  not refuse it.
