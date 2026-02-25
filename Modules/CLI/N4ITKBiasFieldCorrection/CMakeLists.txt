cmake_minimum_required(VERSION 3.16.3...3.19.7 FATAL_ERROR)
project(N4ITKBiasFieldCorrection)
set(CMAKE_CXX_STANDARD "17")

# Prevent ITKConfig.cmake from loading VTK-dependent modules (ITKVtkGlue,
# ITKVTK) when itk-slicer was built with Module_ITKVtkGlue=ON.  Without
# this guard, find_package(ITK) triggers find_package(VTK) -> Qt5 search.
# Pre-setting these guards makes itk_module_load / _itk_module_config_recurse
# skip the VTK-dependent modules without invoking find_package(VTK).
set(_ITK_ITKVtkGlue_USED 1)
set(_ITK_ITKVTK_USED 1)
set(ITKVtkGlue_LOADED TRUE)
set(ITKVTK_LOADED TRUE)


#-----------------------------------------------------------------------------
set(MODULE_NAME N4ITKBiasFieldCorrection)

#-----------------------------------------------------------------------------

#
# SlicerExecutionModel
#
find_package(SlicerExecutionModel REQUIRED)
include(${SlicerExecutionModel_USE_FILE})

#
# ITK
#
set(${PROJECT_NAME}_ITK_COMPONENTS
  ITKBiasCorrection
  ITKCommon
  ITKIOImageBase
  ITKImageGrid
  ITKOptimizers
  ITKThresholding
  )
find_package(ITK 4.6 COMPONENTS ${${PROJECT_NAME}_ITK_COMPONENTS} REQUIRED)
if(ITK_VERSION VERSION_GREATER_EQUAL "5.3")
  foreach(factory_uc IN ITEMS "IMAGEIO" "MESHIO" "TRANSFORMIO")
    set(ITK_NO_${factory_uc}_FACTORY_REGISTER_MANAGER 1)
  endforeach()
else()
  set(ITK_NO_IO_FACTORY_REGISTER_MANAGER 1) # See Libs/ITKFactoryRegistration/CMakeLists.txt
endif()
include(${ITK_USE_FILE})

#-----------------------------------------------------------------------------
SEMMacroBuildCLI(
  NAME ${MODULE_NAME}
  LOGO_HEADER ${Slicer_SOURCE_DIR}/Resources/NAMICLogo.h
  TARGET_LIBRARIES ${ITK_LIBRARIES}
  )

#-----------------------------------------------------------------------------
if(BUILD_TESTING)
  add_subdirectory(Testing)
endif()
