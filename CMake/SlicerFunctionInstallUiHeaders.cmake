################################################################################
#
#  Program: 3D Slicer
#
#  See COPYRIGHT.txt
#  or http://www.slicer.org/copyright/copyright.txt for details.
#
################################################################################

#
# slicer_install_ui_headers(<target> <destination>)
#
# Install the ui_*.h headers AUTOUIC generates for <target> into
# <destination>, with its other headers.  To be called from the directory
# defining <target>.  Installed private headers (*_p.h)
# include them, so projects built against an installed Slicer need them too.
#
function(slicer_install_ui_headers target destination)
  get_property(_isMultiConfig GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
  # Default AUTOGEN_BUILD_DIR; the target may not exist yet.
  set(_autogen_dir "${CMAKE_CURRENT_BINARY_DIR}/${target}_autogen")
  install(DIRECTORY "${_autogen_dir}/include$<$<BOOL:${_isMultiConfig}>:_$<CONFIG>>/"
    DESTINATION ${destination}
    COMPONENT Development
    OPTIONAL
    FILES_MATCHING PATTERN "ui_*.h"
    )
endfunction()
