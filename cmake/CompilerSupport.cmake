# Compiler support policy for gFTL-shared, checked at configure time.
#
# The three version constants below are the only lines to edit when the
# support window moves.  Policy: README.md "Supported compilers".

# gfortran older than this cannot implement documented behavior (v2 copies
# of Set/Map/Deque in gFTL).  Configure fails.
set (GFTL_SHARED_GFORTRAN_KNOWN_BAD_BELOW 13)
# gfortran older than this is outside the support window.  Configure warns.
set (GFTL_SHARED_GFORTRAN_WINDOW_MIN 14)
# ifx releases are numbered by year; older years are outside the window.
set (GFTL_SHARED_IFX_WINDOW_MIN_YEAR 2024)

option (GFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER
  "Downgrade known-bad and dropped compiler errors to warnings" OFF)

function (gftl_shared_check_compiler_support)
  if (NOT CMAKE_Fortran_COMPILER_ID)
    return ()
  endif ()

  set (id "${CMAKE_Fortran_COMPILER_ID}")
  set (version "${CMAKE_Fortran_COMPILER_VERSION}")
  if (GFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER)
    set (override_hint "Continuing because GFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER is ON; containers may fail or misbehave.")
  else ()
    set (override_hint "To configure anyway, set -DGFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER=ON; containers may then fail or misbehave.")
  endif ()

  if (id STREQUAL "GNU")
    if (version VERSION_LESS ${GFTL_SHARED_GFORTRAN_KNOWN_BAD_BELOW})
      set (msg "gFTL-shared requires gfortran ${GFTL_SHARED_GFORTRAN_KNOWN_BAD_BELOW} or newer; found ${version}. Older gfortran miscompiles the gFTL v2 container copies that gFTL-shared builds on. ${override_hint}")
      if (GFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER)
        message (WARNING "${msg}")
      else ()
        message (FATAL_ERROR "${msg}")
      endif ()
    elseif (version VERSION_LESS ${GFTL_SHARED_GFORTRAN_WINDOW_MIN})
      message (WARNING "gfortran ${version} is outside gFTL-shared's support window (gfortran ${GFTL_SHARED_GFORTRAN_WINDOW_MIN} and newer) and will be dropped in the next release.")
    endif ()

  elseif (id STREQUAL "Intel")
    # Classic ifort; ifx reports IntelLLVM.
    set (msg "ifort is no longer supported by gFTL-shared; use ifx. ${override_hint}")
    if (GFTL_SHARED_ALLOW_UNSUPPORTED_COMPILER)
      message (WARNING "${msg}")
    else ()
      message (FATAL_ERROR "${msg}")
    endif ()

  elseif (id STREQUAL "IntelLLVM")
    if (version VERSION_LESS ${GFTL_SHARED_IFX_WINDOW_MIN_YEAR})
      message (WARNING "ifx ${version} is outside gFTL-shared's support window (ifx ${GFTL_SHARED_IFX_WINDOW_MIN_YEAR} and newer) and will be dropped in the next release.")
    endif ()
  endif ()
endfunction ()
