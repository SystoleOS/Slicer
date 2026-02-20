cmake_minimum_required(VERSION 3.31)

#-----------------------------------------------------------------------------
set(MODULE_NAME Colors)

string(TOUPPER ${MODULE_NAME} MODULE_NAME_UPPER)

#-----------------------------------------------------------------------------
set(CMAKE_CXX_STANDARD "17")
#-----------------------------------------------------------------------------
find_package(Slicer REQUIRED)
include(${Slicer_USE_FILE})
# UseSlicer.cmake resets Slicer_INSTALL_QTLOADABLEMODULES_SHARE_DIR to empty
# when Slicer_QTLOADABLEMODULES_SHARE_DIR is unset (standalone builds).
if(NOT Slicer_INSTALL_QTLOADABLEMODULES_SHARE_DIR)
  set(Slicer_INSTALL_QTLOADABLEMODULES_SHARE_DIR
    "./share/Slicer-${Slicer_VERSION}/qt-loadable-modules")
endif()
# Same issue for LIB_DIR.
if(NOT Slicer_INSTALL_QTLOADABLEMODULES_LIB_DIR)
  set(Slicer_INSTALL_QTLOADABLEMODULES_LIB_DIR
    "./lib/Slicer-${Slicer_VERSION}/qt-loadable-modules")
endif()
# SubjectHierarchy include directories are not exported by UseSlicer.cmake in
# system-install builds; SlicerConfig.cmake only records Slicer_Libs_INCLUDE_DIRS
# (which covers MRMLCore/MRMLLogic/qMRMLWidgets) but not the qt-loadable-module
# headers.  Set them from the known install-tree layout.
# MRMLCore/MRMLLogic/qMRMLWidgets must also be set explicitly because
# SlicerMacroBuildModuleQtLibrary (used by SubjectHierarchyPlugins) does not
# add Slicer_Libs_INCLUDE_DIRS automatically; the sub-module lists them as
# individual *_INCLUDE_DIRS variables.
if(NOT Slicer_SUPERBUILD)
  if(NOT qSlicerSubjectHierarchyModuleWidgets_INCLUDE_DIRS)
    set(qSlicerSubjectHierarchyModuleWidgets_INCLUDE_DIRS
      "${Slicer_HOME}/include/Slicer-${Slicer_VERSION}/qt-loadable-modules/qSlicerSubjectHierarchyModuleWidgets")
  endif()
  if(NOT vtkSlicerSubjectHierarchyModuleLogic_INCLUDE_DIRS)
    set(vtkSlicerSubjectHierarchyModuleLogic_INCLUDE_DIRS
      "${Slicer_HOME}/include/Slicer-${Slicer_VERSION}/qt-loadable-modules/vtkSlicerSubjectHierarchyModuleLogic")
  endif()
  if(NOT MRMLCore_INCLUDE_DIRS)
    set(MRMLCore_INCLUDE_DIRS "${Slicer_HOME}/include/MRMLCore")
  endif()
  if(NOT MRMLLogic_INCLUDE_DIRS)
    set(MRMLLogic_INCLUDE_DIRS "${Slicer_HOME}/include/MRMLLogic")
  endif()
  if(NOT qMRMLWidgets_INCLUDE_DIRS)
    set(qMRMLWidgets_INCLUDE_DIRS "${Slicer_HOME}/include/qMRMLWidgets")
  endif()
endif()

#-----------------------------------------------------------------------------
add_subdirectory(MRML)
add_subdirectory(VTKWidgets)
add_subdirectory(Logic)
add_subdirectory(MRMLDM)
add_subdirectory(Widgets)
add_subdirectory(SubjectHierarchyPlugins)

#-----------------------------------------------------------------------------
set(MODULE_EXPORT_DIRECTIVE "Q_SLICER_QTMODULES_${MODULE_NAME_UPPER}_EXPORT")

# Additional includes - Current_{source,binary} and Slicer_{Libs,Base} already included
set(MODULE_INCLUDE_DIRECTORIES
  ${CMAKE_CURRENT_SOURCE_DIR}/MRML
  ${CMAKE_CURRENT_BINARY_DIR}/MRML
  ${CMAKE_CURRENT_SOURCE_DIR}/Logic
  ${CMAKE_CURRENT_BINARY_DIR}/Logic
  ${CMAKE_CURRENT_SOURCE_DIR}/Widgets
  ${CMAKE_CURRENT_BINARY_DIR}/Widgets
  ${CMAKE_CURRENT_SOURCE_DIR}/SubjectHierarchyPlugins
  ${CMAKE_CURRENT_BINARY_DIR}/SubjectHierarchyPlugins
  ${qSlicerSubjectHierarchyModuleWidgets_INCLUDE_DIRS}
  )

set(MODULE_SRCS
  qSlicer${MODULE_NAME}Module.cxx
  qSlicer${MODULE_NAME}Module.h
  qSlicer${MODULE_NAME}ModuleWidget.cxx
  qSlicer${MODULE_NAME}ModuleWidget.h
  qSlicer${MODULE_NAME}Reader.cxx
  qSlicer${MODULE_NAME}Reader.h
  )

set(MODULE_MOC_SRCS
  qSlicer${MODULE_NAME}Module.h
  qSlicer${MODULE_NAME}ModuleWidget.h
  qSlicer${MODULE_NAME}Reader.h
  )

set(MODULE_UI_SRCS
  Resources/UI/qSlicer${MODULE_NAME}ModuleWidget.ui
  )

set(MODULE_TARGET_LIBRARIES
  vtkSlicer${MODULE_NAME}ModuleVTKWidgets
  vtkSlicer${MODULE_NAME}ModuleLogic
  vtkSlicer${MODULE_NAME}ModuleMRML
  vtkSlicer${MODULE_NAME}ModuleMRMLDisplayableManager
  qSlicer${MODULE_NAME}ModuleWidgets
  qSlicer${MODULE_NAME}SubjectHierarchyPlugins
  )

set(MODULE_RESOURCES
  Resources/qSlicer${MODULE_NAME}Module.qrc
  )

#-----------------------------------------------------------------------------
slicerMacroBuildLoadableModule(
  NAME ${MODULE_NAME}
  EXPORT_DIRECTIVE ${MODULE_EXPORT_DIRECTIVE}
  INCLUDE_DIRECTORIES ${MODULE_INCLUDE_DIRECTORIES}
  SRCS ${MODULE_SRCS}
  MOC_SRCS ${MODULE_MOC_SRCS}
  UI_SRCS ${MODULE_UI_SRCS}
  TARGET_LIBRARIES ${MODULE_TARGET_LIBRARIES}
  RESOURCES ${MODULE_RESOURCES}
  WITH_GENERIC_TESTS
  )

#-----------------------------------------------------------------------------
if(BUILD_TESTING)
  add_subdirectory(Testing)
endif()
