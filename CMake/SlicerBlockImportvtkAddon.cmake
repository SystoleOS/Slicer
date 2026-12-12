################################################################################
#
#  Program: 3D Slicer
#
#  See COPYRIGHT.txt
#  or http://www.slicer.org/copyright/copyright.txt for details.
#
################################################################################

# Define the imported target "vtkAddon" for a vtkAddon found with
# find_package(vtkAddon).
#
# The configuration file installed by vtkAddon only sets variables
# (vtkAddon_INCLUDE_DIRS, vtkAddon_LIB_DIR, ...).  Libraries linking to the
# bare name "vtkAddon" then carry neither its include directory nor the
# location of its library in their usage requirements, so projects using an
# installed Slicer could not use them.  With an imported target they do.
#
# Included after find_package(vtkAddon) by the libraries using it and by
# SlicerConfig.cmake.  Set SlicerBlockImportvtkAddon_GLOBAL to make the
# target visible in the whole project.

if(NOT TARGET vtkAddon)
  find_library(vtkAddon_LIBRARY
    NAMES vtkAddon
    HINTS "${vtkAddon_LIB_DIR}"
    NO_DEFAULT_PATH
    )
  if(NOT vtkAddon_LIBRARY)
    message(FATAL_ERROR "vtkAddon library not found in vtkAddon_LIB_DIR: ${vtkAddon_LIB_DIR}")
  endif()
  set(_global)
  if(SlicerBlockImportvtkAddon_GLOBAL)
    set(_global GLOBAL)
  endif()
  add_library(vtkAddon UNKNOWN IMPORTED ${_global})
  set_target_properties(vtkAddon PROPERTIES
    IMPORTED_LOCATION "${vtkAddon_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${vtkAddon_INCLUDE_DIRS}"
    )
  unset(_global)
endif()
