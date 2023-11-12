set(PROJECT_NAME MaterialSystem)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/cstringhash.h"
    "../common/materialsystem/IShaderSystem.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basetypes.h"
    "../public/bumpvects.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/crtmemdebug.h"
    "../public/filesystem.h"
    "../public/imageloader.h"
    "../public/interface.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialproxyfactory.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/IShader.h"
    "../public/materialsystem/ishaderapi.h"
    "../public/materialsystem/itexture.h"
    "../public/materialsystem/materialsystem_config.h"
    "../public/mathlib.h"
    "../public/mempool.h"
    "../public/pixelwriter.h"
    "../public/s3_intrf.h"
    "../public/tgaloader.h"
    "../public/tgawriter.h"
    "../public/utlbuffer.h"
    "../public/utlmemory.h"
    "../public/utlrbtree.h"
    "../public/utlsymbol.h"
    "../public/utlvector.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vmatrix.h"
    "../public/vplane.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "colorspace.h"
    "IHardwareConfigInternal.h"
    "imagepacker.h"
    "imaterialinternal.h"
    "imaterialsysteminternal.h"
    "ishaderutil.h"
    "itextureinternal.h"
    "materialsystem_global.h"
    "matrendertexture.h"
    "resource.h"
    "shaderapi.h"
    "shadersystem.h"
    "texturemanager.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Shader_Source
    "wireframe.cpp"
)
source_group("Shader Source" FILES ${Shader_Source})

set(Source_Files
    "../public/characterset.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/keyvalues.cpp"
    "../public/mathlib.cpp"
    "../public/mempool.cpp"
    "../public/tgaloader.cpp"
    "../public/tgawriter.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlsymbol.cpp"
    "../public/vmatrix.cpp"
    "cmaterial.cpp"
    "cmaterialsystem.cpp"
    "cmaterialvar.cpp"
    "colorspace.cpp"
    "ctexture.cpp"
    "imagepacker.cpp"
    "materialsystem_global.cpp"
    "matrendertexture.cpp"
    "shadersystem.cpp"
    "texturemanager.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Shader_Source}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "materialsystem"
        TARGET_NAME_RELEASE  "materialsystem"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "materialsystem"
        TARGET_NAME_RELEASE  "materialsystem"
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "materialsystem"
        ARCHIVE_OUTPUT_NAME_RELEASE  "materialsystem"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "materialsystem"
        ARCHIVE_OUTPUT_NAME_RELEASE  "materialsystem"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "fopen=dont_use_fopen;"
            "_DEBUG;"
            "_WIN32;"
            "DEFINE_MATERIALSYSTEM_INTERFACE;"
            "WIN32;"
            "_USRDLL;"
            "MATERIALSYSTEM_EXPORTS;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WINDOWS;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "DEFINE_MATERIALSYSTEM_INTERFACE;"
            "WIN32;"
            "_USRDLL;"
            "MATERIALSYSTEM_EXPORTS;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WINDOWS;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "fopen=dont_use_fopen;"
            "_DEBUG;"
            "_WIN32;"
            "DEFINE_MATERIALSYSTEM_INTERFACE;"
            "WIN32;"
            "_USRDLL;"
            "MATERIALSYSTEM_EXPORTS;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WINDOWS;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "DEFINE_MATERIALSYSTEM_INTERFACE;"
            "WIN32;"
            "_USRDLL;"
            "MATERIALSYSTEM_EXPORTS;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WINDOWS;"
            "PROTECTED_THINGS_ENABLE;"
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
                /W4;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                /W4;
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
                /W4;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(cmaterial.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(cmaterialsystem.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(cmaterialvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(colorspace.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(ctexture.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(imagepacker.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(materialsystem_global.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(shadersystem.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(texturemanager.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(wireframe.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:msvcrt.lib;
                /NODEFAULTLIB:libc.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd.lib;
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
                /NODEFAULTLIB:msvcrt.lib;
                /NODEFAULTLIB:libc.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd.lib;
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
        OUTPUT "..\\..\\bin\\MaterialSystem.dll;..\\..\\bin\\MaterialSystem.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\MaterialSystem.dll attrib -r ..\\..\\bin\\MaterialSystem.dll
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\MaterialSystem.pdb attrib -r ..\\..\\bin\\MaterialSystem.pdb
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\MaterialSystem.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}MaterialSystem.pdb" copy "${OUTPUT_DIRECTORY}MaterialSystem.pdb" ..\\..\\bin\\MaterialSystem.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\MaterialSystem.dll attrib -r ..\\..\\bin\\MaterialSystem.dll
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\MaterialSystem.pdb attrib -r ..\\..\\bin\\MaterialSystem.pdb
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\MaterialSystem.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}MaterialSystem.pdb" copy "${OUTPUT_DIRECTORY}MaterialSystem.pdb" ..\\..\\bin\\MaterialSystem.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\MaterialSystem.dll;..\\..\\bin\\MaterialSystem.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\MaterialSystem.dll attrib -r ..\\..\\bin\\MaterialSystem.dll
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\MaterialSystem.pdb attrib -r ..\\..\\bin\\MaterialSystem.pdb
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\MaterialSystem.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}MaterialSystem.pdb" copy "${OUTPUT_DIRECTORY}MaterialSystem.pdb" ..\\..\\bin\\MaterialSystem.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\MaterialSystem.dll attrib -r ..\\..\\bin\\MaterialSystem.dll
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\MaterialSystem.pdb attrib -r ..\\..\\bin\\MaterialSystem.pdb
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\MaterialSystem.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}MaterialSystem.pdb" copy "${OUTPUT_DIRECTORY}MaterialSystem.pdb" ..\\..\\bin\\MaterialSystem.pdb
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    tier0
    vstdlib
    vtf
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "odbc32;"
            "odbccp32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "odbc32;"
            "odbccp32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
        ">"
    )
endif()

