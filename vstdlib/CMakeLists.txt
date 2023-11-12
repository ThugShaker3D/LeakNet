set(PROJECT_NAME vstdlib)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/IKeyValuesSystem.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../public/mempool.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/utlsymbol.cpp"
    "commandline.cpp"
    "KeyValuesSystem.cpp"
    "random.cpp"
    "strtools.cpp"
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
        TARGET_NAME_DEBUG    "vstdlib"
        TARGET_NAME_RELEASE  "vstdlib"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vstdlib"
        TARGET_NAME_RELEASE  "vstdlib"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "vstdlib"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vstdlib"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vstdlib"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vstdlib"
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
            "_USRDLL;"
            "VSTDLIB_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "VSTDLIB_DLL_EXPORT;"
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
            "_USRDLL;"
            "VSTDLIB_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "VSTDLIB_DLL_EXPORT;"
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
        OUTPUT "..\\..\\bin\\vstdlib.dll;..\\..\\bin\\vstdlib.pdb;..\\lib\\public\\vstdlib.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vstdlib.dll attrib -r ..\\..\\bin\\vstdlib.dll
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vstdlib.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vstdlib.pdb" copy "${OUTPUT_DIRECTORY}vstdlib.pdb" ..\\..\\bin\\vstdlib.pdb
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist ..\\lib\\public\\vstdlib.lib attrib -r ..\\lib\\public\\vstdlib.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vstdlib.lib" copy "${OUTPUT_DIRECTORY}vstdlib.lib" ..\\lib\\public\\vstdlib.lib
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vstdlib.dll attrib -r ..\\..\\bin\\vstdlib.dll
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vstdlib.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vstdlib.pdb" copy "${OUTPUT_DIRECTORY}vstdlib.pdb" ..\\..\\bin\\vstdlib.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\lib\\public\\vstdlib.lib attrib -r ..\\lib\\public\\vstdlib.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vstdlib.lib" copy "${OUTPUT_DIRECTORY}vstdlib.lib" ..\\lib\\public\\vstdlib.lib
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\vstdlib.dll;..\\..\\bin\\vstdlib.pdb;..\\lib\\public\\vstdlib.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vstdlib.dll attrib -r ..\\..\\bin\\vstdlib.dll
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vstdlib.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vstdlib.pdb" copy "${OUTPUT_DIRECTORY}vstdlib.pdb" ..\\..\\bin\\vstdlib.pdb
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist ..\\lib\\public\\vstdlib.lib attrib -r ..\\lib\\public\\vstdlib.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vstdlib.lib" copy "${OUTPUT_DIRECTORY}vstdlib.lib" ..\\lib\\public\\vstdlib.lib
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vstdlib.dll attrib -r ..\\..\\bin\\vstdlib.dll
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\bin\\ mkdir ..\\..\\bin\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vstdlib.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vstdlib.pdb" copy "${OUTPUT_DIRECTORY}vstdlib.pdb" ..\\..\\bin\\vstdlib.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\lib\\public\\vstdlib.lib attrib -r ..\\lib\\public\\vstdlib.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vstdlib.lib" copy "${OUTPUT_DIRECTORY}vstdlib.lib" ..\\lib\\public\\vstdlib.lib
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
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
    target_link_directories(${PROJECT_NAME} PUBLIC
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

