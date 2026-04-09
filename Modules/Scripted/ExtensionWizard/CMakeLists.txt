cmake_minimum_required(VERSION 3.16.3...3.19.7 FATAL_ERROR)
project(ExtensionWizard)

set(CMAKE_CXX_STANDARD "17")

find_package(Slicer REQUIRED)
include(${Slicer_USE_FILE})

if(NOT Slicer_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_QTSCRIPTEDMODULES_LIB_DIR
      "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()
if(NOT Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR)
  set(Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR
      "lib/Slicer-${Slicer_VERSION}/qt-scripted-modules")
endif()

#-----------------------------------------------------------------------------
set(MODULE_NAME ExtensionWizard)

#-----------------------------------------------------------------------------
set(MODULE_PYTHON_SCRIPTS
  ${MODULE_NAME}.py
  ${MODULE_NAME}Lib/__init__.py
  ${MODULE_NAME}Lib/CreateComponentDialog.py
  ${MODULE_NAME}Lib/DirectoryListWidget.py
  ${MODULE_NAME}Lib/EditableTreeWidget.py
  ${MODULE_NAME}Lib/EditExtensionMetadataDialog.py
  ${MODULE_NAME}Lib/LoadModulesDialog.py
  ${MODULE_NAME}Lib/ModuleInfo.py
  ${MODULE_NAME}Lib/SettingsPanel.py
  ${MODULE_NAME}Lib/TemplatePathUtilities.py
  )

slicerFunctionAddPythonQtResources(MODULE_PYTHON_RESOURCES
  ${MODULE_NAME}Lib/${MODULE_NAME}.qrc
  )

#-----------------------------------------------------------------------------
slicerMacroBuildScriptedModule(
  NAME ${MODULE_NAME}
  SCRIPTS ${MODULE_PYTHON_SCRIPTS} ${MODULE_PYTHON_RESOURCES}
  WITH_GENERIC_TESTS
  )
