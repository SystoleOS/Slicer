cmake_minimum_required(VERSION 3.16.3...3.19.7 FATAL_ERROR)
project(SampleData)

set(CMAKE_CXX_STANDARD "17")

find_package(Slicer REQUIRED)
include(${Slicer_USE_FILE})

# Slicer_QTSCRIPTEDMODULES_LIB_DIR and Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR
# are only populated in SlicerConfig.cmake when Slicer is built with
# Slicer_BUILD_QTSCRIPTEDMODULES=ON.  When building a standalone scripted module
# against an installed Slicer that has Slicer_BUILD_QTSCRIPTEDMODULES=OFF these
# variables are empty; set them here so slicerMacroBuildScriptedModule installs
# files to the correct location.
if(NOT Slicer_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_QTSCRIPTEDMODULES_LIB_DIR
      "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()
if(NOT Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR
      "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()

#-----------------------------------------------------------------------------
set(MODULE_NAME SampleData)

#-----------------------------------------------------------------------------
set(MODULE_PYTHON_SCRIPTS
  ${MODULE_NAME}.py
  )

set(MODULE_PYTHON_RESOURCES
  Resources/Icons/BaselineVolume.png
  Resources/Icons/CTACardio.png
  Resources/Icons/CTCardioSeq.png
  Resources/Icons/CTPCardioSeq.png
  Resources/Icons/CTChest.png
  Resources/Icons/CTLiver.png
  Resources/Icons/DTIBrain.png
  Resources/Icons/DTIVolume.png
  Resources/Icons/dwi.png
  Resources/Icons/DZ-CBCT.png
  Resources/Icons/MRBrainTumor1.png
  Resources/Icons/MRBrainTumor2.png
  Resources/Icons/MRHead.png
  Resources/Icons/MRProstate.png
  Resources/Icons/Panoramix-cropped.png
  Resources/Icons/PreDentalSurgery.png
  Resources/Icons/CTBrain.png
  Resources/Icons/TinyPatient.png
  )

#-----------------------------------------------------------------------------
slicerMacroBuildScriptedModule(
  NAME ${MODULE_NAME}
  SCRIPTS ${MODULE_PYTHON_SCRIPTS}
  RESOURCES ${MODULE_PYTHON_RESOURCES}
  WITH_GENERIC_TESTS
  )

#-----------------------------------------------------------------------------
if(BUILD_TESTING)

  # Register the unittest subclass in the main script as a ctest.
  # Note that the test will also be available at runtime.
  slicer_add_python_unittest(SCRIPT ${MODULE_NAME}.py)

endif()
