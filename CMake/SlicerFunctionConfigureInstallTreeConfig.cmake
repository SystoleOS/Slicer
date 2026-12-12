################################################################################
#
#  Program: 3D Slicer
#
#  See COPYRIGHT.txt
#  or http://www.slicer.org/copyright/copyright.txt for details.
#
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.
#
################################################################################

#
# slicer_configure_install_tree_config(<output_file>)
#
# Configure CMake/SlicerConfig.cmake.in for an installation of Slicer into
# <output_file>, and install it, together with the files it refers to, as
# part of the "Development" component.
#
# Called from SlicerGenerateSlicerConfig.cmake after the build-tree config was
# configured: the *_CONFIG variables computed there are reused, and only those
# pointing into the source or build tree are overridden, in function scope.
#
function(slicer_configure_install_tree_config output_file)

  # Installed directories, relative to the installation prefix.
  foreach(_dir IN ITEMS BIN LIB SHARE INCLUDE)
    string(REGEX REPLACE "^\\./" "" _install_${_dir} "${Slicer_INSTALL_${_dir}_DIR}")
  endforeach()
  set(_install_cmake "${_install_LIB}/CMake")
  set(_install_extensions_cmake "${_install_cmake}/Extensions")
  set(_install_hierarchy "${_install_LIB}/hierarchy")
  set(_install_templates "${_install_SHARE}/Templates")

  # The installed SlicerConfig.cmake locates the installation prefix from its
  # own location.
  file(RELATIVE_PATH _config_to_prefix "/prefix/${_install_LIB}" "/prefix")
  set(Slicer_CONFIG_INSTALL_PREFIX_CODE
"# Installation prefix, from the location of this file.
get_filename_component(Slicer_INSTALL_CONFIG_PREFIX \"\${CMAKE_CURRENT_LIST_DIR}/${_config_to_prefix}\" ABSOLUTE)")
  set(_prefix "\${Slicer_INSTALL_CONFIG_PREFIX}")

  set(Slicer_HOME "${_prefix}")
  # An installed Slicer has no build tree: projects using it write what they
  # would write into the Slicer build tree (e.g. Python scripts of libraries
  # into ${Slicer_BINARY_DIR}/${Slicer_QTSCRIPTEDMODULES_LIB_DIR}) into their
  # own build tree.
  set(Slicer_BINARY_DIR "\${CMAKE_BINARY_DIR}")
  set(CMAKE_INSTALL_PREFIX "${_prefix}")
  set(Slicer_CMAKE_DIR "${_prefix}/${_install_cmake}")
  set(Slicer_EXTENSIONS_CMAKE_DIR "${_prefix}/${_install_extensions_cmake}")
  set(Slicer_USE_FILE_CONFIG "${_prefix}/${_install_LIB}/UseSlicer.cmake")
  set(Slicer_TARGETS_FILE "${_prefix}/${_install_LIB}/SlicerTargets.cmake")
  set(Slicer_ITKFACTORIES_DIR "${_prefix}/${Slicer_INSTALL_ITKFACTORIES_DIR}")
  set(Slicer_EXTENSION_GENERATE_CONFIG "${_prefix}/${_install_cmake}/SlicerExtensionGenerateConfig.cmake")
  set(Slicer_EXTENSION_CPACK_CONFIG "${_prefix}/${_install_cmake}/SlicerExtensionCPack.cmake")
  set(Slicer_EXTENSION_CPACK_BUNDLE_FIXUP_CONFIG "${_prefix}/${_install_cmake}/SlicerExtensionCPackBundleFixup.cmake.in")
  set(Slicer_EXPORT_HEADER_TEMPLATE "${_prefix}/${_install_cmake}/qSlicerExport.h.in")
  set(Slicer_QRCC_SCRIPT "${_prefix}/${_install_cmake}/qrcc.py")
  set(Slicer_LICENSE_FILE_CONFIG "${_prefix}/${_install_SHARE}/License.txt")
  set(Slicer_README_FILE_CONFIG "${_prefix}/${_install_SHARE}/README.md")
  set(Slicer_CXX_MODULE_TEST_TEMPLATES_DIR_CONFIG "${_prefix}/${_install_templates}/Cxx")
  set(Slicer_PYTHON_MODULE_TEST_TEMPLATES_DIR_CONFIG "${_prefix}/${_install_templates}/Python")
  # Where projects write the VTK wrap hierarchy files of their libraries: their
  # own build tree, as Slicer writes its own into its build tree.
  set(Slicer_VTK_WRAP_HIERARCHY_DIR "\${CMAKE_BINARY_DIR}")
  # Logos compiled into module libraries, for their acknowledgment text.
  set(Slicer_LOGOS_RESOURCE "${_prefix}/${_install_SHARE}/Resources/qSlicer.qrc")
  # Test data of an installed Slicer is not available.
  set(Slicer_ExternalData_OBJECT_STORES "")

  # A launcher is installed at the root of the installation, if any.
  # Without a launcher, tests of projects start the application itself, which
  # sets up its own environment, and run other executables with SLICER_HOME
  # set, so that those creating an application set up the same environment.
  if(Slicer_USE_CTKAPPLAUNCHER)
    set(Slicer_LAUNCHER_EXECUTABLE_CONFIG
      "${_prefix}/${Slicer_MAIN_PROJECT_APPLICATION_NAME}${CMAKE_EXECUTABLE_SUFFIX}")
    set(Slicer_LAUNCH_COMMAND_CONFIG "${Slicer_LAUNCHER_EXECUTABLE_CONFIG};--launch")
  else()
    set(Slicer_LAUNCHER_EXECUTABLE_CONFIG
      "${_prefix}/${_install_BIN}/${Slicer_MAIN_PROJECT_APPLICATION_NAME}${CMAKE_EXECUTABLE_SUFFIX}")
    set(Slicer_LAUNCH_COMMAND_CONFIG "\${CMAKE_COMMAND};-E;env;SLICER_HOME=${_prefix}")
  endif()

  # The compilers Slicer was built with are not required to build against an
  # installation, which is typically used with the compiler of the system it
  # is installed on.  An empty value disables the check.
  set(Slicer_CMAKE_C_COMPILER_CONFIG "")
  set(Slicer_CMAKE_CXX_COMPILER_CONFIG "")

  # Command line modules
  set(SlicerExecutionModel_CLI_LIBRARY_WRAPPER_CXX_CONFIG
    "${_prefix}/${_install_templates}/CLI/SEMCommandLineLibraryWrapper.cxx")
  set(SlicerExecutionModel_EXTRA_INCLUDE_DIRECTORIES_CONFIG
    "${_prefix}/include/SlicerBaseCLI;${_prefix}/include/ITKFactoryRegistration;${_prefix}/${_install_INCLUDE}")

  # VTK wrap hierarchy files of the installed libraries
  set(Slicer_WRAP_HIERARCHY_FILES_CONFIG "")
  set(_hierarchy_files)
  get_property(_wrap_hierarchy_targets GLOBAL PROPERTY SLICER_WRAP_HIERARCHY_TARGETS)
  foreach(target IN LISTS _wrap_hierarchy_targets)
    get_filename_component(_name "${${target}_WRAP_HIERARCHY_FILE}" NAME)
    string(APPEND Slicer_WRAP_HIERARCHY_FILES_CONFIG "
set(${target}_WRAP_HIERARCHY_FILE
  \"${_prefix}/${_install_hierarchy}/${_name}\")")
    list(APPEND _hierarchy_files "${${target}_WRAP_HIERARCHY_FILE}")
  endforeach()

  # Include directories: set from the imported targets, once they are loaded.
  foreach(_var IN ITEMS
      Slicer_Libs_INCLUDE_DIRS Slicer_Base_INCLUDE_DIRS
      Slicer_ModuleLogic_INCLUDE_DIRS Slicer_ModuleMRML_INCLUDE_DIRS
      Slicer_ModuleWidgets_INCLUDE_DIRS
      ITKFactoryRegistration_INCLUDE_DIRS MRMLCore_INCLUDE_DIRS
      MRMLLogic_INCLUDE_DIRS MRMLCLI_INCLUDE_DIRS qMRMLWidgets_INCLUDE_DIRS
      RemoteIO_INCLUDE_DIRS vtkITK_INCLUDE_DIRS
      vtkSegmentationCore_INCLUDE_DIRS vtkTeem_INCLUDE_DIRS)
    set(${_var}_CONFIG "")
  endforeach()
  set(Slicer_INCLUDE_MODULE_DIRS_CONFIG "")
  set(Slicer_INCLUDE_MODULE_LOGIC_DIRS_CONFIG "")
  set(Slicer_INCLUDE_MODULE_MRML_DIRS_CONFIG "")
  set(Slicer_INCLUDE_MODULE_WIDGET_DIRS_CONFIG "")
  get_property(_exported_targets GLOBAL PROPERTY Slicer_INSTALL_EXPORTED_TARGETS)
  set(Slicer_CONFIG_INCLUDE_DIRS_FROM_TARGETS_CODE
"# Include directories of the installed libraries, from their imported targets.
set(Slicer_Libs_INCLUDE_DIRS \"\${Slicer_INSTALL_CONFIG_PREFIX}/${_install_INCLUDE}\")
foreach(_slicer_lib IN ITEMS ${_exported_targets})
  get_target_property(_slicer_lib_include_dirs \${_slicer_lib} INTERFACE_INCLUDE_DIRECTORIES)
  set(\${_slicer_lib}_INCLUDE_DIRS \"\${_slicer_lib_include_dirs}\"
    CACHE INTERNAL \"\${_slicer_lib} includes\" FORCE)
  list(APPEND Slicer_Libs_INCLUDE_DIRS \${_slicer_lib_include_dirs})
endforeach()
list(APPEND Slicer_Libs_INCLUDE_DIRS \${vtkAddon_INCLUDE_DIRS})
list(REMOVE_DUPLICATES Slicer_Libs_INCLUDE_DIRS)
set(Slicer_Base_INCLUDE_DIRS \${Slicer_Libs_INCLUDE_DIRS})

# Modules and extensions installed separately from Slicer, in this
# installation or under any CMAKE_PREFIX_PATH prefix, install their CMake
# package into the cmake directory of the Slicer library directory (see
# SlicerFunctionInstallProjectPackage.cmake).  Make them findable with
# find_package(<name>), as extensions do for EXTENSION_DEPENDS.
set(_slicer_prefixes \"\${Slicer_INSTALL_CONFIG_PREFIX}\" \${CMAKE_PREFIX_PATH})
if(DEFINED ENV{CMAKE_PREFIX_PATH})
  string(REPLACE \":\" \";\" _slicer_env_prefixes \"\$ENV{CMAKE_PREFIX_PATH}\")
  list(APPEND _slicer_prefixes \${_slicer_env_prefixes})
endif()
set(Slicer_PACKAGES_DIRS)
foreach(_slicer_prefix IN LISTS _slicer_prefixes)
  if(IS_DIRECTORY \"\${_slicer_prefix}/${_install_LIB}/cmake\")
    list(APPEND Slicer_PACKAGES_DIRS \"\${_slicer_prefix}/${_install_LIB}/cmake\")
  endif()
endforeach()
list(REMOVE_DUPLICATES Slicer_PACKAGES_DIRS)
list(APPEND CMAKE_PREFIX_PATH \${Slicer_PACKAGES_DIRS})

# Modules requested as components, e.g. find_package(Slicer COMPONENTS Markups):
# the package of a module built on its own is named SlicerModule<Module>.
set(_slicer_components \${Slicer_FIND_COMPONENTS})
list(REMOVE_ITEM _slicer_components ConfigurePrerequisites)
foreach(_slicer_component IN LISTS _slicer_components)
  find_package(SlicerModule\${_slicer_component} QUIET)
  set(Slicer_\${_slicer_component}_FOUND \${SlicerModule\${_slicer_component}_FOUND})
  if(Slicer_FIND_REQUIRED_\${_slicer_component} AND NOT Slicer_\${_slicer_component}_FOUND)
    message(FATAL_ERROR \"Slicer module \${_slicer_component} not found: no SlicerModule\${_slicer_component}Config.cmake in \${Slicer_PACKAGES_DIRS}\")
  endif()
endforeach()

# Projects that do not request the modules they use as components get all
# installed modules and extensions, as all the modules of a build tree are
# available to the projects built against it.
if(NOT _slicer_components)
  foreach(_slicer_dir IN LISTS Slicer_PACKAGES_DIRS)
    file(GLOB _slicer_configs \"\${_slicer_dir}/*/*Config.cmake\")
    foreach(_slicer_config IN LISTS _slicer_configs)
      get_filename_component(_slicer_package \"\${_slicer_config}\" NAME)
      string(REGEX REPLACE \"Config\\\\.cmake$\" \"\" _slicer_package \"\${_slicer_package}\")
      # Not the project being configured, should it also be installed.
      if(NOT _slicer_package STREQUAL PROJECT_NAME)
        find_package(\${_slicer_package} QUIET)
      endif()
    endforeach()
  endforeach()
endif()
foreach(_slicer_var IN ITEMS prefix prefixes env_prefixes components component dir configs config package)
  unset(_slicer_\${_slicer_var})
endforeach()
unset(_slicer_var)")

  configure_file(
    ${Slicer_SOURCE_DIR}/CMake/SlicerConfig.cmake.in
    ${output_file} @ONLY)

  # Install the configuration and the files it refers to.
  install(FILES ${output_file}
    DESTINATION ${Slicer_INSTALL_LIB_DIR} COMPONENT Development)
  install(FILES
    ${Slicer_SOURCE_DIR}/CMake/SlicerExtensionConfig.cmake.in
    ${Slicer_SOURCE_DIR}/CMake/SlicerExtensionCPackBundleFixup.cmake.in
    ${Slicer_SOURCE_DIR}/Utilities/Scripts/qrcc.py
    DESTINATION ${_install_cmake} COMPONENT Development)
  file(GLOB _extensions_cmake_files
    "${Slicer_SOURCE_DIR}/Extensions/CMake/*.cmake"
    "${Slicer_SOURCE_DIR}/Extensions/CMake/*.cmake.in")
  install(FILES ${_extensions_cmake_files}
    DESTINATION ${_install_extensions_cmake} COMPONENT Development)
  # Found relative to the extension CMake files by
  # SlicerFunctionGenerateExtensionDescription.cmake, as in the source tree.
  install(FILES
    ${Slicer_SOURCE_DIR}/Utilities/Templates/Extensions/extension_description.s4ext.in
    DESTINATION ${_install_LIB}/Utilities/Templates/Extensions COMPONENT Development)
  install(FILES
    ${Slicer_SOURCE_DIR}/License.txt
    ${Slicer_SOURCE_DIR}/README.md
    DESTINATION ${_install_SHARE} COMPONENT Development)
  install(FILES ${Slicer_SOURCE_DIR}/Resources/qSlicer.qrc
    DESTINATION ${_install_SHARE}/Resources COMPONENT Development)
  install(DIRECTORY ${Slicer_SOURCE_DIR}/Resources/Logos
    DESTINATION ${_install_SHARE}/Resources COMPONENT Development)
  install(DIRECTORY ${Slicer_CXX_MODULE_TEST_TEMPLATES_DIR}/
    DESTINATION ${_install_templates}/Cxx COMPONENT Development
    FILES_MATCHING PATTERN "*.in")
  install(DIRECTORY ${Slicer_PYTHON_MODULE_TEST_TEMPLATES_DIR}/
    DESTINATION ${_install_templates}/Python COMPONENT Development
    FILES_MATCHING PATTERN "*.in")
  if(SlicerExecutionModel_CLI_LIBRARY_WRAPPER_CXX)
    install(FILES ${SlicerExecutionModel_CLI_LIBRARY_WRAPPER_CXX}
      DESTINATION ${_install_templates}/CLI COMPONENT Development)
  endif()
  if(_hierarchy_files)
    install(FILES ${_hierarchy_files}
      DESTINATION ${_install_hierarchy} COMPONENT Development)
  endif()
endfunction()
