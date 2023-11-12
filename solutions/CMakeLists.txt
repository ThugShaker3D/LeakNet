cmake_minimum_required(VERSION 3.16.0 FATAL_ERROR)

set(CMAKE_SYSTEM_VERSION 10.0 CACHE STRING "" FORCE)

project(everything C CXX)

################################################################################
# Set target arch type if empty. Visual studio solution generator provides it.
################################################################################
#if(NOT CMAKE_VS_PLATFORM_NAME)
    set(CMAKE_VS_PLATFORM_NAME "x86")
#endif()
message("${CMAKE_VS_PLATFORM_NAME} architecture in use")

if(NOT ("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64"
     OR "${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86"))
    message(FATAL_ERROR "${CMAKE_VS_PLATFORM_NAME} arch is not supported!")
endif()

################################################################################
# Global configuration types
################################################################################
set(CMAKE_CONFIGURATION_TYPES
    "Debug"
    "Release"
    "Template"
    CACHE STRING "" FORCE
)

################################################################################
# Global compiler options
################################################################################
if(MSVC)
    # remove default flags provided with CMake for MSVC
    set(CMAKE_C_FLAGS "")
    set(CMAKE_C_FLAGS_DEBUG "")
    set(CMAKE_C_FLAGS_RELEASE "")
    set(CMAKE_C_FLAGS_TEMPLATE "")
    set(CMAKE_CXX_FLAGS "")
    set(CMAKE_CXX_FLAGS_DEBUG "")
    set(CMAKE_CXX_FLAGS_RELEASE "")
    set(CMAKE_CXX_FLAGS_TEMPLATE "")
endif()

################################################################################
# Global linker options
################################################################################
if(MSVC)
    # remove default flags provided with CMake for MSVC
    set(CMAKE_EXE_LINKER_FLAGS "")
    set(CMAKE_MODULE_LINKER_FLAGS "")
    set(CMAKE_SHARED_LINKER_FLAGS "")
    set(CMAKE_STATIC_LINKER_FLAGS "")
    set(CMAKE_EXE_LINKER_FLAGS_DEBUG "${CMAKE_EXE_LINKER_FLAGS}")
    set(CMAKE_MODULE_LINKER_FLAGS_DEBUG "${CMAKE_MODULE_LINKER_FLAGS}")
    set(CMAKE_SHARED_LINKER_FLAGS_DEBUG "${CMAKE_SHARED_LINKER_FLAGS}")
    set(CMAKE_STATIC_LINKER_FLAGS_DEBUG "${CMAKE_STATIC_LINKER_FLAGS}")
    set(CMAKE_EXE_LINKER_FLAGS_RELEASE "${CMAKE_EXE_LINKER_FLAGS}")
    set(CMAKE_MODULE_LINKER_FLAGS_RELEASE "${CMAKE_MODULE_LINKER_FLAGS}")
    set(CMAKE_SHARED_LINKER_FLAGS_RELEASE "${CMAKE_SHARED_LINKER_FLAGS}")
    set(CMAKE_STATIC_LINKER_FLAGS_RELEASE "${CMAKE_STATIC_LINKER_FLAGS}")
    set(CMAKE_EXE_LINKER_FLAGS_TEMPLATE "${CMAKE_EXE_LINKER_FLAGS}")
    set(CMAKE_MODULE_LINKER_FLAGS_TEMPLATE "${CMAKE_MODULE_LINKER_FLAGS}")
    set(CMAKE_SHARED_LINKER_FLAGS_TEMPLATE "${CMAKE_SHARED_LINKER_FLAGS}")
    set(CMAKE_STATIC_LINKER_FLAGS_TEMPLATE "${CMAKE_STATIC_LINKER_FLAGS}")
endif()

################################################################################
# Nuget packages function stub.
################################################################################
function(use_package TARGET PACKAGE VERSION)
    message(WARNING "No implementation of use_package. Create yours. "
                    "Package \"${PACKAGE}\" with version \"${VERSION}\" "
                    "for target \"${TARGET}\" is ignored!")
endfunction()

################################################################################
# Common utils
################################################################################
include(CMake/Utils.cmake)

################################################################################
# Additional Global Settings(add specific info there)
################################################################################
include(CMake/GlobalSettingsInclude.cmake OPTIONAL)

################################################################################
# Use solution folders feature
################################################################################
set_property(GLOBAL PROPERTY USE_FOLDERS ON)

################################################################################
# Sub-projects
################################################################################
add_subdirectory(../appframework ${CMAKE_BINARY_DIR}/appframework)
add_subdirectory(../cl_dll ${CMAKE_BINARY_DIR}/client_tf2)
add_subdirectory(../dedicated ${CMAKE_BINARY_DIR}/Dedicated)
add_subdirectory(../dlls ${CMAKE_BINARY_DIR}/server_tf2)
add_subdirectory(../engine ${CMAKE_BINARY_DIR}/engine)
add_subdirectory(../engine/voice_codecs/miles ${CMAKE_BINARY_DIR}/miles)
add_subdirectory(../engine/voice_codecs/minimp3 ${CMAKE_BINARY_DIR}/minimp3)
add_subdirectory(../filesystem/filesystem_stdio ${CMAKE_BINARY_DIR}/FileSystem_Steam)
add_subdirectory(../gameui ${CMAKE_BINARY_DIR}/GameUI)
add_subdirectory(../ivp/havana/havok/hk_base ${CMAKE_BINARY_DIR}/hk_base)
add_subdirectory(../ivp/havana/havok/hk_math ${CMAKE_BINARY_DIR}/hk_math)
add_subdirectory(../ivp/ivp_workspaces_src/win32 ${CMAKE_BINARY_DIR}/havana_constraints)
add_subdirectory(../launcher ${CMAKE_BINARY_DIR}/launcher)
add_subdirectory(../launcher_main ${CMAKE_BINARY_DIR}/launcher_main)
add_subdirectory(../master ${CMAKE_BINARY_DIR}/HLMaster)
add_subdirectory(../master/hlmodmaster ${CMAKE_BINARY_DIR}/hlmodmaster)
add_subdirectory(../master/mastertest ${CMAKE_BINARY_DIR}/mastertest)
add_subdirectory(../materialsystem ${CMAKE_BINARY_DIR}/MaterialSystem)
add_subdirectory(../materialsystem/shaderdx8 ${CMAKE_BINARY_DIR}/shaderapidx8)
add_subdirectory(../materialsystem/shaderempty ${CMAKE_BINARY_DIR}/shaderapiempty)
add_subdirectory(../materialsystem/stdshaders ${CMAKE_BINARY_DIR}/shader_nvfx_ps20)
add_subdirectory(../shaderlib ${CMAKE_BINARY_DIR}/shaderlib)
add_subdirectory(../status ${CMAKE_BINARY_DIR}/Status)
add_subdirectory(../studiorender ${CMAKE_BINARY_DIR}/StudioRender)
add_subdirectory(../tier0 ${CMAKE_BINARY_DIR}/tier0)
add_subdirectory(../Tracker/ServerBrowser ${CMAKE_BINARY_DIR}/ServerBrowser)
add_subdirectory(../Tracker/sqldb_mysql ${CMAKE_BINARY_DIR}/sqldb_mysql)
add_subdirectory(../Tracker/TrackerDBG ${CMAKE_BINARY_DIR}/TrackerDBG)
add_subdirectory(../Tracker/TrackerNET ${CMAKE_BINARY_DIR}/TrackerNET)
add_subdirectory(../Tracker/TrackerServer ${CMAKE_BINARY_DIR}/TrackerServer)
add_subdirectory(../Tracker/TrackerSRV ${CMAKE_BINARY_DIR}/TrackerSRV)
add_subdirectory(../Tracker/TrackerUI ${CMAKE_BINARY_DIR}/TrackerUI)
add_subdirectory(../Tracker/TrackerVGUI ${CMAKE_BINARY_DIR}/trackervgui)
add_subdirectory(../unitlib ${CMAKE_BINARY_DIR}/unitlib)
add_subdirectory(../utils/bsppack ${CMAKE_BINARY_DIR}/bsppack)
add_subdirectory(../utils/bspzip ${CMAKE_BINARY_DIR}/bspzip)
add_subdirectory(../utils/bugreporter ${CMAKE_BINARY_DIR}/bugreporter)
add_subdirectory(../utils/classcheck ${CMAKE_BINARY_DIR}/classcheck)
add_subdirectory(../utils/glview ${CMAKE_BINARY_DIR}/glview)
add_subdirectory(../utils/height2normal ${CMAKE_BINARY_DIR}/height2normal)
add_subdirectory(../utils/hlfaceposer ${CMAKE_BINARY_DIR}/hlfaceposer)
add_subdirectory(../utils/hlmviewer/src ${CMAKE_BINARY_DIR}/hlmv)
add_subdirectory(../utils/makels ${CMAKE_BINARY_DIR}/makels)
add_subdirectory(../utils/makevmt ${CMAKE_BINARY_DIR}/makevmt)
add_subdirectory(../utils/mdl35decompil ${CMAKE_BINARY_DIR}/mdl35decompil)
add_subdirectory(../utils/mxtk/msvc ${CMAKE_BINARY_DIR}/mxtoolkitwin32)
add_subdirectory(../utils/mysqlpp/vs2022 ${CMAKE_BINARY_DIR}/mysqlpp)
add_subdirectory(../utils/newdat ${CMAKE_BINARY_DIR}/newdat)
add_subdirectory(../utils/nvtristriplib ${CMAKE_BINARY_DIR}/NVTriStripLib)
add_subdirectory(../utils/phonemeextractor ${CMAKE_BINARY_DIR}/phonemeextractor_ims)
add_subdirectory(../utils/printbones ${CMAKE_BINARY_DIR}/printbones)
add_subdirectory(../utils/printdummy1 ${CMAKE_BINARY_DIR}/printdummy1)
add_subdirectory(../utils/scenemanager ${CMAKE_BINARY_DIR}/scenemanager)
add_subdirectory(../utils/studiomdl ${CMAKE_BINARY_DIR}/studiomdl)
add_subdirectory(../utils/tgadiff ${CMAKE_BINARY_DIR}/tgadiff)
add_subdirectory(../utils/unittest ${CMAKE_BINARY_DIR}/unittest)
add_subdirectory(../utils/vbsp ${CMAKE_BINARY_DIR}/vbsp)
add_subdirectory(../utils/vbspinfo ${CMAKE_BINARY_DIR}/vbspinfo)
add_subdirectory(../utils/vgui_panel_zoo ${CMAKE_BINARY_DIR}/panel_zoo)
add_subdirectory(../utils/vmpi ${CMAKE_BINARY_DIR}/vmpi)
add_subdirectory(../utils/vrad ${CMAKE_BINARY_DIR}/vrad_dll)
add_subdirectory(../utils/vrad_launcher ${CMAKE_BINARY_DIR}/vrad_launcher)
add_subdirectory(../utils/vtex ${CMAKE_BINARY_DIR}/vtex_dll)
add_subdirectory(../utils/vtf2tga ${CMAKE_BINARY_DIR}/vtf2tga)
add_subdirectory(../utils/vtfdiff ${CMAKE_BINARY_DIR}/vtfdiff)
add_subdirectory(../utils/vvis ${CMAKE_BINARY_DIR}/vvis_dll)
add_subdirectory(../utils/vvis_launcher ${CMAKE_BINARY_DIR}/vvis_launcher)
add_subdirectory(../vgui2/controls ${CMAKE_BINARY_DIR}/vgui_controls)
add_subdirectory(../vgui2/game_controls ${CMAKE_BINARY_DIR}/game_controls)
add_subdirectory(../vgui2/src ${CMAKE_BINARY_DIR}/vgui2)
add_subdirectory(../vgui2/vgui_surfacelib ${CMAKE_BINARY_DIR}/vgui_surfacelib)
add_subdirectory(../vguimatsurface ${CMAKE_BINARY_DIR}/vguimatsurface)
add_subdirectory(../vphysics ${CMAKE_BINARY_DIR}/vphysics)
add_subdirectory(../vstdlib ${CMAKE_BINARY_DIR}/vstdlib)
add_subdirectory(../vtf ${CMAKE_BINARY_DIR}/vtf)
add_subdirectory(../worldcraft ${CMAKE_BINARY_DIR}/Worldcraft)

