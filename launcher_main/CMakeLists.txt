set(PROJECT_NAME launcher_main)

################################################################################
# Source groups
################################################################################
set(Source_Files
    "main.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_executable(${PROJECT_NAME} ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "launcher_main"
        TARGET_NAME_RELEASE  "launcher_main"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "launcher_main"
        TARGET_NAME_RELEASE  "launcher_main"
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
            "_DEBUG;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "_WIN32;"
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
                /Oi;
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /Oi;
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL:NO;
                /FIXED:NO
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
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL:NO;
                /FIXED:NO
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
        OUTPUT "..\\..\\hl2.exe;..\\..\\hl2.pdb;..\\..\\tf2.exe;..\\..\\tf2.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\hl2.exe attrib -r ..\\..\\hl2.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\hl2.exe
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\tf2.exe attrib -r ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\tf2.pdb
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\hl2.pdb
        COMMAND    $<CONFIG:Debug> REM attrib -r ..\\..\\tf2.dat
        COMMAND    $<CONFIG:Debug> REM attrib -r ..\\..\\hl2.dat
        COMMAND    $<CONFIG:Debug> REM ..\\..\\bin\\newdat ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> REM ..\\..\\bin\\newdat ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> if exist ..\\..\\hl2.exe attrib -r ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> if exist ..\\..\\tf2.exe attrib -r ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\tf2.pdb
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\hl2.pdb
        COMMAND  $<CONFIG:Release> REM attrib -r ..\\..\\tf2.dat
        COMMAND  $<CONFIG:Release> REM attrib -r ..\\..\\hl2.dat
        COMMAND  $<CONFIG:Release> REM ..\\..\\bin\\newdat ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> REM ..\\..\\bin\\newdat ..\\..\\hl2.exe
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\hl2.exe;..\\..\\hl2.pdb;..\\..\\tf2.exe;..\\..\\tf2.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\hl2.exe attrib -r ..\\..\\hl2.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\hl2.exe
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\tf2.exe attrib -r ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\tf2.pdb
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\hl2.pdb
        COMMAND    $<CONFIG:Debug> REM attrib -r ..\\..\\tf2.dat
        COMMAND    $<CONFIG:Debug> REM attrib -r ..\\..\\hl2.dat
        COMMAND    $<CONFIG:Debug> REM ..\\..\\bin\\newdat ..\\..\\tf2.exe
        COMMAND    $<CONFIG:Debug> REM ..\\..\\bin\\newdat ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> if exist ..\\..\\hl2.exe attrib -r ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\hl2.exe
        COMMAND  $<CONFIG:Release> if exist ..\\..\\tf2.exe attrib -r ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\tf2.pdb
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}launcher_main.pdb" copy "${OUTPUT_DIRECTORY}launcher_main.pdb" ..\\..\\hl2.pdb
        COMMAND  $<CONFIG:Release> REM attrib -r ..\\..\\tf2.dat
        COMMAND  $<CONFIG:Release> REM attrib -r ..\\..\\hl2.dat
        COMMAND  $<CONFIG:Release> REM ..\\..\\bin\\newdat ..\\..\\tf2.exe
        COMMAND  $<CONFIG:Release> REM ..\\..\\bin\\newdat ..\\..\\hl2.exe
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    launcher
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "user32"
        ">"
        "$<$<CONFIG:Release>:"
            "user32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "user32"
        ">"
        "$<$<CONFIG:Release>:"
            "user32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public/"
        ">"
    )
endif()

