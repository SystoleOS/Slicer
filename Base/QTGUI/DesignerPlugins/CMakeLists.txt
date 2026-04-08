set(KIT ${PROJECT_NAME}DesignerPlugins)
project(${KIT})

#
# See CTK/CMake/ctkMacroBuildQtPlugin.cmake for details
#

# The header '${KIT}Export.h' will be automatically configured.
set(${KIT}_EXPORT "Q_SLICER_DESIGNER_PLUGINS_EXPORT")

# Source files
set(${KIT}_SRCS
  qSlicerQTGUIAbstractPlugin.cxx
  qSlicerQTGUIPlugins.cxx

  qSlicerDirectoryListViewPlugin.cxx
  qSlicerModulePanelPlugin.cxx
  qSlicerModulesListViewPlugin.cxx
  qSlicerMouseModeToolBarPlugin.cxx
  qSlicerWidgetPlugin.cxx
  )

set(${KIT}_MOC_SRCS
  qSlicerQTGUIAbstractPlugin.h
  qSlicerQTGUIPlugins.h
  qSlicerDirectoryListViewPlugin.h
  qSlicerModulePanelPlugin.h
  qSlicerModulesListViewPlugin.h
  qSlicerMouseModeToolBarPlugin.h
  qSlicerWidgetPlugin.h
  )

set(${KIT}_TARGET_LIBRARIES
  qSlicerBaseQTGUI
  qSlicerBaseQTCLI
  )

ctkMacroBuildQtDesignerPlugin(
  NAME ${PROJECT_NAME}
  EXPORT_DIRECTIVE ${${KIT}_EXPORT}
  FOLDER "Core-Base"
  SRCS ${${KIT}_SRCS}
  MOC_SRCS ${${KIT}_MOC_SRCS}
  TARGET_LIBRARIES ${${KIT}_TARGET_LIBRARIES}
  )
