cmake_minimum_required(VERSION 3.16.3...3.19.7 FATAL_ERROR)
project(DICOMLib)

set(CMAKE_CXX_STANDARD "17")

find_package(Slicer REQUIRED)
include(${Slicer_USE_FILE})

# UseSlicer.cmake resets QTLOADABLEMODULES dirs to empty in standalone builds.
if(NOT Slicer_INSTALL_QTLOADABLEMODULES_BIN_DIR)
  set(Slicer_INSTALL_QTLOADABLEMODULES_BIN_DIR
    "./lib/Slicer-${Slicer_VERSION}/qt-loadable-modules")
endif()
if(NOT Slicer_INSTALL_QTLOADABLEMODULES_SHARE_DIR)
  set(Slicer_INSTALL_QTLOADABLEMODULES_SHARE_DIR
    "./share/Slicer-${Slicer_VERSION}/qt-loadable-modules")
endif()
if(NOT Slicer_INSTALL_QTLOADABLEMODULES_LIB_DIR)
  set(Slicer_INSTALL_QTLOADABLEMODULES_LIB_DIR
    "./lib/Slicer-${Slicer_VERSION}/qt-loadable-modules")
endif()
# QTSCRIPTEDMODULES dirs for the Python files installed by slicerMacroBuildScriptedModule.
if(NOT Slicer_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_QTSCRIPTEDMODULES_LIB_DIR
    "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()
if(NOT Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR
    "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()

# ctkMacroBuildLibWrapper requires PYTHON_LIBRARIES at the top-level scope.
# find_package(PythonLibs) is called inside add_subdirectory(Logic) via macros,
# but subdirectory variables do not propagate to the parent scope.  Call it here
# so PYTHON_LIBRARIES is visible when add_subdirectory(Widgets) is processed.
find_package(PythonLibs QUIET)
if(NOT PYTHON_LIBRARIES AND PYTHON_LIBRARY)
  set(PYTHON_LIBRARIES "${PYTHON_LIBRARY}")
endif()

# CTK's config pulls in find_dependency(DCMTK), making DCMTK headers available
# for Widgets sources that include ctkDICOMDatabase.h.
find_package(CTK REQUIRED)

#-----------------------------------------------------------------------------
set(MODULE_NAME DICOMLib)
string(TOUPPER ${MODULE_NAME} MODULE_NAME_UPPER)

#-----------------------------------------------------------------------------
add_subdirectory(Logic)
add_subdirectory(Widgets)
add_subdirectory(SubjectHierarchyPlugins)

#-----------------------------------------------------------------------------
set(MODULE_PYTHON_SCRIPTS
  __init__
  DICOMBrowser
  DICOMExportScalarVolume
  DICOMExportScene
  DICOMPlugin
  DICOMPluginSelector
  DICOMProcesses
  DICOMRecentActivityWidget
  DICOMSendDialog
  DICOMUtils
  )

set(MODULE_PYTHON_RESOURCES
  Resources/DICOM/dcmtk/storescu-seg.cfg
  )

#-----------------------------------------------------------------------------
slicerMacroBuildScriptedModule(
  NAME ${MODULE_NAME}
  SCRIPTS ${MODULE_PYTHON_SCRIPTS}
  RESOURCES ${MODULE_PYTHON_RESOURCES}
  WITH_SUBDIR
  )

#-----------------------------------------------------------------------------
if(BUILD_TESTING)
#  add_subdirectory(Testing)
endif()
