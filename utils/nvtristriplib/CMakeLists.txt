set(PROJECT_NAME NVTriStripLib)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "nvtristrip.h"
    "nvtristripobjects.h"
    "vertexcache.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "nvtristrip.cpp"
    "nvtristripobjects.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} STATIC ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "NvTriStrip"
        TARGET_NAME_RELEASE  "NvTriStrip"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "NvTriStrip"
        TARGET_NAME_RELEASE  "NvTriStrip"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WIN32;"
            "_DEBUG;"
            "_WINDOWS"
        ">"
        "$<$<CONFIG:Release>:"
            "_WIN32;"
            "NDEBUG;"
            "_WINDOWS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WIN32;"
            "_DEBUG;"
            "_WINDOWS"
        ">"
        "$<$<CONFIG:Release>:"
            "_WIN32;"
            "NDEBUG;"
            "_WINDOWS"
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
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    endif()
endif()

################################################################################
# Pre link events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        TARGET ${PROJECT_NAME}
        PRE_LINK
        COMMANDS
        COMMAND    $<CONFIG:Debug> attrib -r debug/nvtristrip.lib
        COMMAND  $<CONFIG:Release> attrib -r release/nvtristrip.lib
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        TARGET ${PROJECT_NAME}
        PRE_LINK
        COMMANDS
        COMMAND    $<CONFIG:Debug> attrib -r debug/nvtristrip.lib
        COMMAND  $<CONFIG:Release> attrib -r release/nvtristrip.lib
    )
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\lib\\public\\nvtristrip.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\lib\\public\\nvtristrip.lib attrib -r ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}nvtristrip.lib" copy "${OUTPUT_DIRECTORY}nvtristrip.lib" ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}nvtristriplib.pdb" copy "${OUTPUT_DIRECTORY}nvtristriplib.pdb" "..\\..\\lib\\public\\nvtristrip.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\lib\\public\\nvtristrip.lib attrib -r ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}nvtristrip.lib" copy "${OUTPUT_DIRECTORY}nvtristrip.lib" ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}nvtristriplib.pdb" copy "${OUTPUT_DIRECTORY}nvtristriplib.pdb" "..\\..\\lib\\public\\nvtristrip.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\lib\\public\\nvtristrip.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\lib\\public\\nvtristrip.lib attrib -r ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}nvtristrip.lib" copy "${OUTPUT_DIRECTORY}nvtristrip.lib" ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}nvtristriplib.pdb" copy "${OUTPUT_DIRECTORY}nvtristriplib.pdb" "..\\..\\lib\\public\\nvtristrip.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\lib\\public\\nvtristrip.lib attrib -r ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}nvtristrip.lib" copy "${OUTPUT_DIRECTORY}nvtristrip.lib" ..\\..\\lib\\public\\nvtristrip.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}nvtristriplib.pdb" copy "${OUTPUT_DIRECTORY}nvtristriplib.pdb" "..\\..\\lib\\public\\nvtristrip.pdb"
    )
endif()

