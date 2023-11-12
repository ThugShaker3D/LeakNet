set(PROJECT_NAME miles)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../../common/Miles/MSS.H"
    "../../../public/interface.h"
    "../../../public/vaudio/ivaudio.h"
    "milesbase.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../../public/interface.cpp"
    "../../../public/tier0/memoverride.cpp"
    "../frame_encoder/voice_codec_frame.cpp"
    "milesbase.cpp"
    "mp3_miles.cpp"
    "voice_codec_miles.cpp"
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
        TARGET_NAME_DEBUG    "miles"
        TARGET_NAME_RELEASE  "miles"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "miles"
        TARGET_NAME_RELEASE  "miles"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "miles"
        ARCHIVE_OUTPUT_NAME_RELEASE  "miles"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "miles"
        ARCHIVE_OUTPUT_NAME_RELEASE  "miles"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../frame_encoder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../..;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../move"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../frame_encoder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../..;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../move"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../frame_encoder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../..;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../move"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../frame_encoder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../..;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../move"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "MILES_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "WINDOWS_IGNORE_PACKING_MISMATCH;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "MILES_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "WINDOWS_IGNORE_PACKING_MISMATCH;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "MILES_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "WINDOWS_IGNORE_PACKING_MISMATCH;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "MILES_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "WINDOWS_IGNORE_PACKING_MISMATCH;"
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
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG:FULL;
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
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\..\\bin\\vaudio_miles.dll;..\\..\\..\\..\\bin\\vaudio_miles.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin\\vaudio_miles.dll
        COMMAND    $<CONFIG:Debug> call ..\\..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\bin\\vaudio_miles.pdb
        COMMAND  $<CONFIG:Release> call ..\\..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin\\vaudio_miles.dll
        COMMAND  $<CONFIG:Release> call ..\\..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\bin\\vaudio_miles.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\..\\bin\\vaudio_miles.dll;..\\..\\..\\..\\bin\\vaudio_miles.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin\\vaudio_miles.dll
        COMMAND    $<CONFIG:Debug> call ..\\..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\bin\\vaudio_miles.pdb
        COMMAND  $<CONFIG:Release> call ..\\..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\bin\\vaudio_miles.dll
        COMMAND  $<CONFIG:Release> call ..\\..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\bin\\vaudio_miles.pdb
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

