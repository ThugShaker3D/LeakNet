set(PROJECT_NAME vbsp)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "notes.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "../../common/disp_powerinfo.h"
    "../../common/disp_vertindex.h"
    "detail.h"
    "disp_lightmap_alpha.h"
    "disp_vbsp.h"
    "faces.h"
    "materialpatch.h"
    "vbsp.h"
    "writebsp.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Header_Files__Common_header_files
    "../../common/builddisp.h"
    "../../public/chunkfile.h"
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.h"
    "../../public/filesystem_tools.h"
    "../../public/gamebspfile.h"
    "../../public/interface.h"
    "../../public/tokenreader.h"
    "../common/bsplib.h"
    "../common/cmdlib.h"
    "../common/map_shared.h"
    "../common/pacifier.h"
    "../common/polylib.h"
    "../common/utilmatlib.h"
    "../vmpi/vmpi.h"
    "disp_ivp.h"
    "ivp.h"
)
source_group("Header Files\\Common header files" FILES ${Header_Files__Common_header_files})

set(Public_Headers
    "../../common/disp_common.h"
    "../../public/amd3dx.h"
    "../../public/arraystack.h"
    "../../public/basetypes.h"
    "../../public/bspfile.h"
    "../../public/bspflags.h"
    "../../public/bsptreedata.h"
    "../../public/bumpvects.h"
    "../../public/cmodel.h"
    "../../public/collisionutils.h"
    "../../public/commonmacros.h"
    "../../public/tier0/dbg.h"
    "../../public/imageloader.h"
    "../../public/iscratchpad3d.h"
    "../../public/mathlib.h"
    "../../public/nmatrix.h"
    "../../public/ntree.h"
    "../../public/nvector.h"
    "../../public/phyfile.h"
    "../../public/physdll.h"
    "../../public/plane.h"
    "../../public/scratchpad3d.h"
    "../../public/studio.h"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlsymbol.h"
    "../../public/utlvector.h"
    "../../public/vcollide.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vector4d.h"
    "../../public/vmatrix.h"
    "../../public/vphysics_interface.h"
    "../../public/vplane.h"
    "../../public/wadtypes.h"
    "../../public/worldsize.h"
    "../common/mstristrip.h"
    "../common/qfiles.h"
    "../common/scriplib.h"
    "../common/threads.h"
)
source_group("Public Headers" FILES ${Public_Headers})

set(Source_Files
    "../../common/disp_common.cpp"
    "../../common/disp_powerinfo.cpp"
    "../../public/collisionutils.cpp"
    "../../public/keyvalues.cpp"
    "../../public/mathlib.cpp"
    "../../public/mempool.cpp"
    "../../public/physdll.cpp"
    "../../public/scratchpad3d.cpp"
    "../../public/utlbuffer.cpp"
    "../../public/utlsymbol.cpp"
    "../../public/vmatrix.cpp"
    "../common/mstristrip.cpp"
    "../common/utilmatlib.cpp"
    "brushbsp.cpp"
    "csg.cpp"
    "cubemap.cpp"
    "detail.cpp"
    "detailobjects.cpp"
    "disp_ivp.cpp"
    "disp_lightmap_alpha.cpp"
    "disp_vbsp.cpp"
    "faces.cpp"
    "glfile.cpp"
    "ivp.cpp"
    "leakfile.cpp"
    "map.cpp"
    "materialpatch.cpp"
    "nodraw.cpp"
    "normals.cpp"
    "overlay.cpp"
    "portals.cpp"
    "prtfile.cpp"
    "staticprop.cpp"
    "textures.cpp"
    "tree.cpp"
    "vbsp.cpp"
    "writebsp.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__Common_Files
    "../../common/builddisp.cpp"
    "../../public/characterset.cpp"
    "../../public/checksum_crc.cpp"
    "../../public/chunkfile.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_tools.cpp"
    "../../public/interface.cpp"
    "../../public/tokenreader.cpp"
    "../common/bsplib.cpp"
    "../common/cmdlib.cpp"
    "../common/map_shared.cpp"
    "../common/pacifier.cpp"
    "../common/polylib.cpp"
    "../common/scriplib.cpp"
    "../common/threads.cpp"
)
source_group("Source Files\\Common Files" FILES ${Source_Files__Common_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Header_Files__Common_header_files}
    ${Public_Headers}
    ${Source_Files}
    ${Source_Files__Common_Files}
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
        TARGET_NAME_DEBUG    "vbsp"
        TARGET_NAME_RELEASE  "vbsp"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vbsp"
        TARGET_NAME_RELEASE  "vbsp"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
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
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        $<$<CONFIG:Debug>:
            MultiThreadedDebug
        >
        $<$<CONFIG:Release>:
            MultiThreaded
        >
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
endif()
set_target_properties(${PROJECT_NAME} PROPERTIES MSVC_RUNTIME_LIBRARY ${MSVC_RUNTIME_LIBRARY_STR})

################################################################################
# Include directories
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "DEBUG;"
            "MACRO_MATHLIB;"
            "_WIN32;"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "MACRO_MATHLIB;"
            "_WIN32;"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "DEBUG;"
            "MACRO_MATHLIB;"
            "_WIN32;"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "MACRO_MATHLIB;"
            "_WIN32;"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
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
                /RTC1;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /RTC1;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:libcd;
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:libcd;
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>"  "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>"  "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>"  "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>"  "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    FileSystem_Stdio
    MaterialSystem
    shaderapiempty
    stdshader_dbg
    stdshader_dx6
    stdshader_dx7
    stdshader_dx8
    stdshader_dx9
    tier0
    vphysics
    vstdlib
    vtf
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "ws2_32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "ws2_32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "ws2_32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "ws2_32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

