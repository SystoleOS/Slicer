
include(${Slicer_CMAKE_DIR}/SlicerMacroBuildBaseQtLibrary.cmake)

include_directories(
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${CMAKE_CURRENT_SOURCE_DIR}/QTCore
  ${CMAKE_CURRENT_BINARY_DIR}/QTCore
  )

# Like the libraries in Libs/, install development files of the non-Qt base
# libraries when Slicer's development files are installed.
foreach(_base_lib IN ITEMS SlicerBaseLogic SlicerBaseCLI)
  set(${_base_lib}_INSTALL_NO_DEVELOPMENT ${Slicer_INSTALL_NO_DEVELOPMENT})
endforeach()

add_subdirectory(Logic)
add_subdirectory(QTCore)
add_subdirectory(QTGUI)
add_subdirectory(QTCLI)
add_subdirectory(CLI)

if(Slicer_USE_PYTHONQT)
  add_subdirectory(Python)
endif()

# Since "QTApp" depends on "Modules/Core", the folder is included in the top-level CMakeLists.txt
# after "Modules/Core" folder.
