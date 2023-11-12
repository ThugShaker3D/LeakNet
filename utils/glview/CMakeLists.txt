set(PROJECT_NAME glview)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../public/mathlib.h"
    "../common/cmdlib.h"
    "glos.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Resource_Files
    #"../../../../../../Program Files/Microsoft Visual Studio/VC98/Include/BASETSD.H"
)
source_group("Resource Files" FILES ${Resource_Files})

set(Source_Files
    "../../public/mathlib.cpp"
    "glview.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__common_files
    "../../public/characterset.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_tools.cpp"
    "../../public/interface.cpp"
    "../../public/physdll.cpp"
    "../common/cmdlib.cpp"
)
source_group("Source Files\\common files" FILES ${Source_Files__common_files})

set(ALL_FILES
    ${Header_Files}
    ${Resource_Files}
    ${Source_Files}
    ${Source_Files__common_files}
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
        TARGET_NAME_DEBUG    "glview"
        TARGET_NAME_RELEASE  "glview"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "glview"
        TARGET_NAME_RELEASE  "glview"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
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
            "PROTECTED_THINGS_DISABLE"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "PROTECTED_THINGS_DISABLE"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "PROTECTED_THINGS_DISABLE"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "PROTECTED_THINGS_DISABLE"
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
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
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
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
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
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG;
                /SUBSYSTEM:WINDOWS;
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
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
                /DEBUG;
                /SUBSYSTEM:WINDOWS;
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
        OUTPUT "..\\..\\..\\bin\\glview.exe;..\\..\\..\\bin\\glview.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\glview.exe attrib -r ..\\..\\..\\bin\\glview.exe
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\glview.exe attrib -r ..\\..\\..\\bin\\glview.exe
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copy to ..\\..\\..\\bin"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\glview.exe;..\\..\\..\\bin\\glview.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\glview.exe attrib -r ..\\..\\..\\bin\\glview.exe
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\glview.exe attrib -r ..\\..\\..\\bin\\glview.exe
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copy to ..\\..\\..\\bin"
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
            "glu32;"
            "opengl32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "glu32;"
            "opengl32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "glu32;"
            "opengl32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "glu32;"
            "opengl32;"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

