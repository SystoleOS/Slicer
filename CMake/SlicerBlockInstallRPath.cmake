################################################################################
#
#  Program: 3D Slicer
#
#  See COPYRIGHT.txt
#  or http://www.slicer.org/copyright/copyright.txt for details.
#
################################################################################

# Runtime search path of installed binaries when Slicer runs without a
# launcher.
#
# The launcher (Slicer_USE_CTKAPPLAUNCHER) sets the library search path of the
# application from its settings file.  Without it, on ELF platforms, installed
# executables and libraries must find the libraries they need through their
# runtime search path, which CMake clears at installation by default:
#
#  - libraries of the same installation, relative to the binary ($ORIGIN):
#    in the same directory, in its parent and grandparent directories (module
#    libraries in qt-loadable-modules or cli-modules, and their Qt designer
#    plugins in designer/), and in the Slicer library directory (executables
#    in bin, Qt designer plugins of Slicer in lib/QtPlugins/designer);
#  - libraries outside of the build tree that the binary links to (e.g.
#    dependencies installed elsewhere, Slicer itself and its modules for a
#    project built against an installed Slicer), by their absolute location.
#
# Included by the Slicer build and by UseSlicer.cmake.  Entries set by the
# user or the packager (e.g. CMAKE_INSTALL_RPATH=<prefix>/lib) are kept, the
# relative ones are added to them.

if(NOT Slicer_USE_CTKAPPLAUNCHER AND UNIX AND NOT APPLE)
  string(REGEX REPLACE "^\\./" "" _slicer_lib_dir "${Slicer_LIB_DIR}")
  foreach(_slicer_rpath IN ITEMS
      "\$ORIGIN"
      "\$ORIGIN/.."
      "\$ORIGIN/../.."
      "\$ORIGIN/../${_slicer_lib_dir}"
      "\$ORIGIN/../../${_slicer_lib_dir}"
      "\$ORIGIN/../../../${_slicer_lib_dir}"
      )
    if(NOT _slicer_rpath IN_LIST CMAKE_INSTALL_RPATH)
      list(APPEND CMAKE_INSTALL_RPATH "${_slicer_rpath}")
    endif()
  endforeach()
  unset(_slicer_rpath)
  unset(_slicer_lib_dir)
  if(NOT DEFINED CMAKE_INSTALL_RPATH_USE_LINK_PATH)
    set(CMAKE_INSTALL_RPATH_USE_LINK_PATH ON)
  endif()
endif()
