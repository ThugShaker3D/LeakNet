set(PROJECT_NAME StudioRender)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/optimize.h"
    "../public/amd3dx.h"
    "../public/basetypes.h"
    "../public/bspflags.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/convar.h"
    "../public/imageloader.h"
    "../public/interface.h"
    "../public/istudiorender.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/model_types.h"
    "../public/pixelwriter.h"
    "../public/s3_intrf.h"
    "../public/studio.h"
    "../public/utllinkedlist.h"
    "../public/utlmemory.h"
    "../public/utlvector.h"
    "../public/vcollide.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "cstudiorender.h"
    "flexrenderdata.h"
    "studiostats.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/utlbuffer.cpp"
    "../public/vmatrix.cpp"
    "cstudiorender.cpp"
    "flexrenderdata.cpp"
    "r_studio.cpp"
    "r_studiodecal.cpp"
    "r_studiodraw.cpp"
    "r_studioflex.cpp"
    "r_studiolight.cpp"
    "studiostats.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "studiorender"
        TARGET_NAME_RELEASE  "studiorender"
        TARGET_NAME_TEMPLATE "studiorender"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "studiorender"
        TARGET_NAME_RELEASE  "studiorender"
        TARGET_NAME_TEMPLATE "studiorender"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "studiorender"
        ARCHIVE_OUTPUT_NAME_RELEASE  "studiorender"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "studiorender"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "studiorender"
        ARCHIVE_OUTPUT_NAME_RELEASE  "studiorender"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "studiorender"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../common"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../common"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "fopen=dont_use_fopen;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_WIN32"
        ">"
        "IMAGE_LOADER_NO_DXTC;"
        "_USRDLL;"
        "STUDIORENDER_EXPORTS;"
        "_WINDOWS;"
        "PROTECTED_THINGS_ENABLE;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "fopen=dont_use_fopen;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_WIN32"
        ">"
        "IMAGE_LOADER_NO_DXTC;"
        "_USRDLL;"
        "STUDIORENDER_EXPORTS;"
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
                /Oi;
                /Gy-;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
            >
            $<$<CONFIG:Template>:
                /O2;
                /Ob2;
                /Oi;
                /Gy-;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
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
                /Oi;
                /Gy-;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
            >
            $<$<CONFIG:Template>:
                /O2;
                /Ob2;
                /Oi;
                /Gy-;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /SAFESEH:NO;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:CONSOLE
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /SAFESEH:NO;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:CONSOLE
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\studiorender.dll;..\\..\\bin\\studiorender.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\studiorender.dll;..\\..\\bin\\studiorender.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\studiorender.dll attrib -r ..\\..\\bin\\studiorender.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\studiorender.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}studiorender.pdb" copy "${OUTPUT_DIRECTORY}studiorender.pdb" ..\\..\\bin\\studiorender.pdb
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
        "odbccp32"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "odbc32;"
        "odbccp32"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common"
    )
endif()

