set(PROJECT_NAME hlmv)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../../game_shared/bone_setup.h"
    "../../../game_shared/tf_shareddefs.h"
    "../../../public/amd3dx.h"
    "../../../public/appframework/IAppSystem.h"
    "../../../public/basehandle.h"
    "../../../public/basetypes.h"
    "../../../public/bspflags.h"
    "../../../public/characterset.h"
    "../../../public/cmodel.h"
    "../../../public/collisionutils.h"
    "../../../public/commonmacros.h"
    "../../../public/const.h"
    "../../../public/filesystem.h"
    "../../../public/filesystem_helpers.h"
    "../../../public/filesystem_tools.h"
    "../../../public/gametrace.h"
    "../../../public/ihandleentity.h"
    "../../../public/imageloader.h"
    "../../../public/interface.h"
    "../../../public/istudiorender.h"
    "../../../public/materialsystem/imaterial.h"
    "../../../public/materialsystem/imaterialproxyfactory.h"
    "../../../public/materialsystem/imaterialsystem.h"
    "../../../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../../../public/materialsystem/imaterialvar.h"
    "../../../public/materialsystem/imesh.h"
    "../../../public/materialsystem/itexture.h"
    "../../../public/materialsystem/materialsystem_config.h"
    "../../../public/mathlib.h"
    "../../../public/mempool.h"
    "../../../public/mouthinfo.h"
    "../../../public/phyfile.h"
    "../../../public/physdll.h"
    "../../../public/protected_things.h"
    "../../../public/s3_intrf.h"
    "../../../public/string_t.h"
    "../../../public/studio.h"
    "../../../public/tgaloader.h"
    "../../../public/tier0/dbg.h"
    "../../../public/tier0/fasttimer.h"
    "../../../public/tier0/memdbgoff.h"
    "../../../public/tier0/memdbgon.h"
    "../../../public/tier0/platform.h"
    "../../../public/tier0/vprof.h"
    "../../../public/utlbuffer.h"
    "../../../public/utllinkedlist.h"
    "../../../public/utlmemory.h"
    "../../../public/utlrbtree.h"
    "../../../public/utlsymbol.h"
    "../../../public/utlvector.h"
    "../../../public/vcollide.h"
    "../../../public/vcollide_parse.h"
    "../../../public/vector.h"
    "../../../public/vector2d.h"
    "../../../public/vector4d.h"
    "../../../public/vphysics/constraints.h"
    "../../../public/vphysics_interface.h"
    "../../../public/vstdlib/icommandline.h"
    "../../../public/vstdlib/random.h"
    "../../../public/vstdlib/strtools.h"
    "../../../public/vstdlib/vstdlib.h"
    "../../common/cmdlib.h"
    "../../mxtk/include/mx/mx.h"
    "../../mxtk/include/mx/mxbmp.h"
    "../../mxtk/include/mx/mxbutton.h"
    "../../mxtk/include/mx/mxcheckbox.h"
    "../../mxtk/include/mx/mxchoice.h"
    "../../mxtk/include/mx/mxchoosecolor.h"
    "../../mxtk/include/mx/mxevent.h"
    "../../mxtk/include/mx/mxfiledialog.h"
    "../../mxtk/include/mx/mxglwindow.h"
    "../../mxtk/include/mx/mxgroupbox.h"
    "../../mxtk/include/mx/mximage.h"
    "../../mxtk/include/mx/mxinit.h"
    "../../mxtk/include/mx/mxlabel.h"
    "../../mxtk/include/mx/mxlineedit.h"
    "../../mxtk/include/mx/mxlinkedlist.h"
    "../../mxtk/include/mx/mxlistbox.h"
    "../../mxtk/include/mx/mxmatsyswindow.h"
    "../../mxtk/include/mx/mxmenu.h"
    "../../mxtk/include/mx/mxmenubar.h"
    "../../mxtk/include/mx/mxmessagebox.h"
    "../../mxtk/include/mx/mxpath.h"
    "../../mxtk/include/mx/mxpcx.h"
    "../../mxtk/include/mx/mxpopupmenu.h"
    "../../mxtk/include/mx/mxprogressbar.h"
    "../../mxtk/include/mx/mxradiobutton.h"
    "../../mxtk/include/mx/mxscrollbar.h"
    "../../mxtk/include/mx/mxslider.h"
    "../../mxtk/include/mx/mxstring.h"
    "../../mxtk/include/mx/mxtab.h"
    "../../mxtk/include/mx/mxtga.h"
    "../../mxtk/include/mx/mxtogglebutton.h"
    "../../mxtk/include/mx/mxtooltip.h"
    "../../mxtk/include/mx/mxtreeview.h"
    "../../mxtk/include/mx/mxwidget.h"
    "../../mxtk/include/mx/mxwindow.h"
    "attachments_window.h"
    "controlpanel.h"
    "fileassociation.h"
    "matsyswin.h"
    "mdlviewer.h"
    "mxLineEdit2.h"
    "pakviewer.h"
    "physmesh.h"
    "studio_render.h"
    "studiomodel.h"
    "sys.h"
    "viewersettings.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Resources
    "resource.h"
)
source_group("Resources" FILES ${Resources})

set(Source_Files
    "../../../game_shared/bone_setup.cpp"
    "../../../public/characterset.cpp"
    "../../../public/collisionutils.cpp"
    "../../../public/filesystem_helpers.cpp"
    "../../../public/filesystem_tools.cpp"
    "../../../public/imageloader.cpp"
    "../../../public/interface.cpp"
    "../../../public/mathlib.cpp"
    "../../../public/physdll.cpp"
    "../../../public/utlbuffer.cpp"
    "../../../public/utlsymbol.cpp"
    "../../common/cmdlib.cpp"
    "attachments_window.cpp"
    "controlpanel.cpp"
    "fileassociation.cpp"
    "matsyswin.cpp"
    "mdlviewer.cpp"
    "mxLineEdit2.cpp"
    "pakviewer.cpp"
    "physmesh.cpp"
    "studio_flex.cpp"
    "studio_render.cpp"
    "studio_utils.cpp"
    "sys_win.cpp"
    "viewersettings.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Resources}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_executable(${PROJECT_NAME} ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hlmv"
        TARGET_NAME_RELEASE  "hlmv"
        TARGET_NAME_TEMPLATE "hlmv"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hlmv"
        TARGET_NAME_RELEASE  "hlmv"
        TARGET_NAME_TEMPLATE "hlmv"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./HLMV - Release"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        $<$<CONFIG:Debug>:
            MultiThreadedDebug
        >
        $<$<CONFIG:Release>:
            MultiThreaded
        >
        $<$<CONFIG:Template>:
            MultiThreaded
        >
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>,$<CONFIG:Template>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        $<$<CONFIG:Debug>:
            MultiThreadedDebug
        >
        $<$<CONFIG:Release>:
            MultiThreaded
        >
        $<$<CONFIG:Template>:
            MultiThreaded
        >
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>,$<CONFIG:Template>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
endif()
set_target_properties(${PROJECT_NAME} PROPERTIES MSVC_RUNTIME_LIBRARY ${MSVC_RUNTIME_LIBRARY_STR})

################################################################################
# Include directories
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../statemachine;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../mxtk/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../game_shared;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../game_shared/tf2"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../statemachine;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../mxtk/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../game_shared;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../game_shared/tf2"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "VECTOR;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "WIN32;"
        "_WINDOWS;"
        "PROTECTED_THINGS_DISABLE;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "VECTOR;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "WIN32;"
        "_WINDOWS;"
        "PROTECTED_THINGS_DISABLE;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS"
    )
endif()

################################################################################
# Compile and link options
################################################################################
if(MSVC)
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W3;
            /GR;
            /I;
            /mxtk/include";
            ";
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W3;
            /GR;
            /I;
            /mxtk/include";
            ";
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../game_shared/bone_setup.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/collisionutils.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/filesystem_tools.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/imageloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/mathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/physdll.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/utlbuffer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(../../common/cmdlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(attachments_window.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(controlpanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(fileassociation.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(matsyswin.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(mdlviewer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(mxLineEdit2.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(pakviewer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(physmesh.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(studio_flex.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(studio_render.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(studio_utils.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(sys_win.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/I;/mxtk/include";""
        )
    endif()
    source_file_compile_options(viewersettings.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcd.lib;
                /INCREMENTAL:NO
            >
            /NODEFAULTLIB:libc;
            /NOLOGO;
            /DEBUG;
            /SAFESEH:NO;
            /SUBSYSTEM:WINDOWS
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcd.lib;
                /INCREMENTAL:NO
            >
            /NODEFAULTLIB:libc;
            /NOLOGO;
            /DEBUG;
            /SAFESEH:NO;
            /SUBSYSTEM:WINDOWS
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND $<CONFIG:Template> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Performing Custom Build Step on %(FullPath)"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND $<CONFIG:Template> if exist "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Performing Custom Build Step on %(FullPath)"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    mxtoolkitwin32
    tier0
    vphysics
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "comctl32;"
        "winmm"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "comctl32;"
        "winmm"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/public"
    )
endif()

