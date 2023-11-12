set(PROJECT_NAME shaderapidx8)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../dx8sdk/include/d3d8.h"
    "../../dx8sdk/include/d3d8caps.h"
    "../../dx8sdk/include/d3d8types.h"
    "../../dx8sdk/include/d3dx8.h"
    "../../dx8sdk/include/d3dx8core.h"
    "../../dx8sdk/include/d3dx8effect.h"
    "../../dx8sdk/include/d3dx8math.h"
    "../../dx8sdk/include/d3dx8math.inl"
    "../../dx8sdk/include/d3dx8mesh.h"
    "../../dx8sdk/include/d3dx8shape.h"
    "../../dx8sdk/include/d3dx8tex.h"
    "../../dx9sdk/include/d3d9.h"
    "../../dx9sdk/include/d3d9caps.h"
    "../../dx9sdk/include/d3d9types.h"
    "../../dx9sdk/include/d3dx9.h"
    "../../dx9sdk/include/d3dx9anim.h"
    "../../dx9sdk/include/d3dx9core.h"
    "../../dx9sdk/include/d3dx9effect.h"
    "../../dx9sdk/include/d3dx9math.h"
    "../../dx9sdk/include/d3dx9math.inl"
    "../../dx9sdk/include/d3dx9mesh.h"
    "../../dx9sdk/include/d3dx9shader.h"
    "../../dx9sdk/include/d3dx9shape.h"
    "../../dx9sdk/include/d3dx9tex.h"
    "../../utils/scenemanager/workspace.h"
    "cmaterialsystemstats.h"
    "colorformatdx8.h"
    "dynamicib.h"
    "dynamicvb.h"
    "imeshdx8.h"
    "locald3dtypes.h"
    "recording.h"
    "shaderapidx8.h"
    "shaderapidx8_global.h"
    "shadershadowdx8.h"
    "stubd3ddevice.h"
    "texturedx8.h"
    "vertexshaderdx8.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/characterset.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/imageloader.cpp"
    "../../public/interface.cpp"
    "../../public/keyvalues.cpp"
    "../../public/mathlib.cpp"
    "../../public/mempool.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/utlbuffer.cpp"
    "../../public/utlsymbol.cpp"
    "cmaterialsystemstats.cpp"
    "colorformatdx8.cpp"
    "meshdx8.cpp"
    "recording.cpp"
    "shaderapidx8.cpp"
    "shadershadowdx8.cpp"
    "texturedx8.cpp"
    "TransitionTable.cpp"
    "TransitionTable.h"
    "vertexdecl.cpp"
    "vertexdecl.h"
    "vertexshaderdx8.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shaderapidx8"
        TARGET_NAME_RELEASE  "shaderapidx8"
        TARGET_NAME_TEMPLATE "shaderapidx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shaderapidx8"
        TARGET_NAME_RELEASE  "shaderapidx8"
        TARGET_NAME_TEMPLATE "shaderapidx8"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./shaderdx8___Win32_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shaderapidx8"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shaderapidx8"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "shaderapidx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shaderapidx8"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shaderapidx8"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "shaderapidx8"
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
        "$ENV{WindowsSDK_IncludePath};"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../dx9sdk/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/.."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$ENV{WindowsSDK_IncludePath};"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../dx9sdk/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/.."
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_CRT_NON_CONFORMING_SWPRINTFS"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_CRT_NON_CONFORMING_SWPRINTFS"
        ">"
        "SHADERAPIDX9;"
        "_WIN32;"
        "IMAGE_LOADER_NO_DXTC;"
        "WIN32;"
        "_USRDLL;"
        "SHADER_DLL_EXPORT;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WINDOWS;"
        "PROTECTED_THINGS_ENABLE;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_CRT_NON_CONFORMING_SWPRINTFS"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_CRT_NON_CONFORMING_SWPRINTFS"
        ">"
        "SHADERAPIDX9;"
        "_WIN32;"
        "IMAGE_LOADER_NO_DXTC;"
        "WIN32;"
        "_USRDLL;"
        "SHADER_DLL_EXPORT;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WINDOWS;"
        "PROTECTED_THINGS_ENABLE;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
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
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /RTC1;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /SAFESEH:NO;
            /SUBSYSTEM:CONSOLE
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /SAFESEH:NO;
            /SUBSYSTEM:CONSOLE
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\shaderapidx9.dll;..\\..\\..\\bin\\shaderapidx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND $<CONFIG:Template> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\shaderapidx9.dll;..\\..\\..\\bin\\shaderapidx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\shaderapidx9.dll attrib -r ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND $<CONFIG:Template> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shaderapidx9.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\shaderapidx9.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "odbc32;"
        "odbccp32;"
        "legacy_stdio_definitions"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "odbc32;"
        "odbccp32;"
        "legacy_stdio_definitions"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../../lib/public"
    )
endif()

