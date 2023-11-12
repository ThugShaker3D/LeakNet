set(PROJECT_NAME tier0)

################################################################################
# Source groups
################################################################################
set(DESKey
    "DESKey/ALGO.H"
    "DESKey/DK2WIN32.H"
)
source_group("DESKey" FILES ${DESKey})

set(Header_Files
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vcr_shared.h"
    "../public/tier0/vcrmode.h"
    "../public/tier0/vprof.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "cpu.cpp"
    "dbg.cpp"
    "fasttimer.cpp"
    "mem.cpp"
    "memdbg.cpp"
    "memstd.cpp"
    "memvalidate.cpp"
    "platform.cpp"
    "security.cpp"
    "thread.cpp"
    "vcrmode.cpp"
    "vprof.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${DESKey}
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
        TARGET_NAME_DEBUG    "tier0"
        TARGET_NAME_RELEASE  "tier0"
        TARGET_NAME_TEMPLATE "tier0"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "tier0"
        TARGET_NAME_RELEASE  "tier0"
        TARGET_NAME_TEMPLATE "tier0"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "tier0"
        ARCHIVE_OUTPUT_NAME_RELEASE  "tier0"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "tier0"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "tier0"
        ARCHIVE_OUTPUT_NAME_RELEASE  "tier0"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "tier0"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public"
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
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "TIER0_DLL_EXPORT;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "TIER0_DLL_EXPORT;"
        "_WIN32;"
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /SAFESEH:NO
            >
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:WINDOWS;
            /INCREMENTAL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /SAFESEH:NO
            >
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:WINDOWS;
            /INCREMENTAL
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\tier0.dll;..\\..\\bin\\tier0.pdb;..\\lib\\public\\tier0.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND $<CONFIG:Template> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND $<CONFIG:Template> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\tier0.dll;..\\..\\bin\\tier0.pdb;..\\lib\\public\\tier0.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\tier0.dll attrib -r ..\\..\\bin\\tier0.dll
        COMMAND $<CONFIG:Template> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\tier0.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}tier0.pdb" copy "${OUTPUT_DIRECTORY}tier0.pdb" ..\\..\\bin\\tier0.pdb
        COMMAND $<CONFIG:Template> if exist ..\\lib\\public\\tier0.lib attrib -r ..\\lib\\public\\tier0.lib
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}tier0.lib" copy "${OUTPUT_DIRECTORY}tier0.lib" ..\\lib\\public\\tier0.lib
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "ws2_32"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "ws2_32"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
    )
endif()

