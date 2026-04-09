set(SegmentStatisticsPlugins_PYTHON_SCRIPTS
  __init__
  SegmentStatisticsPluginBase
  LabelmapSegmentStatisticsPlugin
  ScalarVolumeSegmentStatisticsPlugin
  ClosedSurfaceSegmentStatisticsPlugin
  )

set(SegmentStatisticsPlugins_PYTHON_RESOURCES
  )

file(MAKE_DIRECTORY "${CMAKE_BINARY_DIR}/${Slicer_QTSCRIPTEDMODULES_LIB_DIR}/SegmentStatisticsPlugins")

ctkMacroCompilePythonScript(
  TARGET_NAME SegmentStatisticsPlugins
  SCRIPTS "${SegmentStatisticsPlugins_PYTHON_SCRIPTS}"
  RESOURCES "${SegmentStatisticsPlugins_PYTHON_RESOURCES}"
  DESTINATION_DIR ${CMAKE_BINARY_DIR}/${Slicer_QTSCRIPTEDMODULES_LIB_DIR}/SegmentStatisticsPlugins
  INSTALL_DIR ${Slicer_INSTALL_QTSCRIPTEDMODULES_LIB_DIR}/SegmentStatisticsPlugins
  NO_INSTALL_SUBDIR
  )
