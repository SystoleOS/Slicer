set(KIT ${PROJECT_NAME})
project(${KIT}Plugins)

#
# See CTK/CMake/ctkMacroBuildQtPlugin.cmake for details
#

# The header '${KIT}PluginsExport.h' will be automatically configured.
set(${KIT}_EXPORT "QMRML_WIDGETS_PLUGINS_EXPORT")

# Source files
set(${KIT}_SRCS
  qMRMLWidgetsAbstractPlugin.cxx
  qMRMLWidgetsPlugin.cxx

  qMRMLCheckableNodeComboBoxPlugin.cxx
  qMRMLClipNodeDisplayWidgetPlugin.cxx
  qMRMLClipNodeWidgetPlugin.cxx
  qMRMLCollapsibleButtonPlugin.cxx
  qMRMLColorTableComboBoxPlugin.cxx
  qMRMLCoordinatesWidgetPlugin.cxx
  qMRMLDisplayNodeViewComboBoxPlugin.cxx
  qMRMLDisplayNodeWidgetPlugin.cxx
  qMRMLEventBrokerWidgetPlugin.cxx
  qMRMLLabelComboBoxPlugin.cxx
  qMRMLLayoutWidgetPlugin.cxx
  qMRMLLinearTransformSliderPlugin.cxx
  qMRMLListWidgetPlugin.cxx
  qMRMLMatrixWidgetPlugin.cxx
  qMRMLModelInfoWidgetPlugin.cxx
  qMRMLNavigationViewPlugin.cxx
  qMRMLNodeAttributeTableViewPlugin.cxx
  qMRMLNodeAttributeTableWidgetPlugin.cxx
  qMRMLNodeComboBoxPlugin.cxx
  qMRMLPlotViewControllerWidgetPlugin.cxx
  qMRMLPlotWidgetPlugin.cxx
  qMRMLRangeWidgetPlugin.cxx
  qMRMLROIWidgetPlugin.cxx
  qMRMLScalarInvariantComboBoxPlugin.cxx
  qMRMLScalarsDisplayWidgetPlugin.cxx
  qMRMLSceneFactoryWidgetPlugin.cxx
  qMRMLSliceControllerWidgetPlugin.cxx
  qMRMLSliceInformationWidgetPlugin.cxx
  qMRMLSliceVerticalControllerWidgetPlugin.cxx
  qMRMLSliceWidgetPlugin.cxx
  qMRMLSliderWidgetPlugin.cxx
  qMRMLSpinBoxPlugin.cxx
  qMRMLTableViewPlugin.cxx
  qMRMLThreeDViewInformationWidgetPlugin.cxx
  qMRMLThreeDViewPlugin.cxx
  qMRMLTransformSlidersPlugin.cxx
  qMRMLTreeViewPlugin.cxx
  qMRMLVolumeInfoWidgetPlugin.cxx
  qMRMLVolumeThresholdWidgetPlugin.cxx
  qMRMLWidgetPlugin.cxx
  qMRMLWindowLevelWidgetPlugin.cxx
  )

set(${KIT}_MOC_SRCS
  qMRMLWidgetsAbstractPlugin.h
  qMRMLWidgetsPlugin.h
  qMRMLCheckableNodeComboBoxPlugin.h
  qMRMLClipNodeDisplayWidgetPlugin.h
  qMRMLClipNodeWidgetPlugin.h
  qMRMLCollapsibleButtonPlugin.h
  qMRMLColorTableComboBoxPlugin.h
  qMRMLCoordinatesWidgetPlugin.h
  qMRMLDisplayNodeViewComboBoxPlugin.h
  qMRMLDisplayNodeWidgetPlugin.h
  qMRMLEventBrokerWidgetPlugin.h
  qMRMLLabelComboBoxPlugin.h
  qMRMLLayoutWidgetPlugin.h
  qMRMLLinearTransformSliderPlugin.h
  qMRMLListWidgetPlugin.h
  qMRMLMatrixWidgetPlugin.h
  qMRMLModelInfoWidgetPlugin.h
  qMRMLNavigationViewPlugin.h
  qMRMLNodeAttributeTableViewPlugin.h
  qMRMLNodeAttributeTableWidgetPlugin.h
  qMRMLNodeComboBoxPlugin.h
  qMRMLPlotViewControllerWidgetPlugin.h
  qMRMLPlotWidgetPlugin.h
  qMRMLRangeWidgetPlugin.h
  qMRMLROIWidgetPlugin.h
  qMRMLScalarInvariantComboBoxPlugin.h
  qMRMLScalarsDisplayWidgetPlugin.h
  qMRMLSceneFactoryWidgetPlugin.h
  qMRMLSliceControllerWidgetPlugin.h
  qMRMLSliceInformationWidgetPlugin.h
  qMRMLSliceVerticalControllerWidgetPlugin.h
  qMRMLSliceWidgetPlugin.h
  qMRMLSliderWidgetPlugin.h
  qMRMLSpinBoxPlugin.h
  qMRMLTableViewPlugin.h
  qMRMLThreeDViewInformationWidgetPlugin.h
  qMRMLThreeDViewPlugin.h
  qMRMLTransformSlidersPlugin.h
  qMRMLTreeViewPlugin.h
  qMRMLVolumeInfoWidgetPlugin.h
  qMRMLVolumeThresholdWidgetPlugin.h
  qMRMLWidgetPlugin.h
  qMRMLWindowLevelWidgetPlugin.h
  )

if(MRML_WIDGETS_HAVE_WEBENGINE_SUPPORT)
  list(APPEND ${KIT}_SRCS
    qMRMLExpandingWebViewPlugin.cxx
    )
  list(APPEND ${KIT}_MOC_SRCS
    qMRMLExpandingWebViewPlugin.h
    )
endif()

set(${KIT}_TARGET_LIBRARIES
  qMRMLWidgets
  )

ctkMacroBuildQtDesignerPlugin(
  NAME ${PROJECT_NAME}
  EXPORT_DIRECTIVE ${${KIT}_EXPORT}
  FOLDER "${${KIT}_FOLDER}"
  SRCS ${${KIT}_SRCS}
  MOC_SRCS ${${KIT}_MOC_SRCS}
  TARGET_LIBRARIES ${${KIT}_TARGET_LIBRARIES}
  )
