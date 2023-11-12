set(PROJECT_NAME phonemeextractor)

################################################################################
# Source groups
################################################################################
set(Source_Files
    "../../public/amd3dx.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basetypes.h"
    "../../public/characterset.cpp"
    "../../public/characterset.h"
    "../../public/commonmacros.h"
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_helpers.h"
    "../../public/filesystem_tools.cpp"
    "../../public/filesystem_tools.h"
    "../../public/interface.cpp"
    "../../public/interface.h"
    "../../public/mathlib.cpp"
    "../../public/mathlib.h"
    "../../public/protected_things.h"
    "../../public/sentence.cpp"
    "../../public/sentence.h"
    "../../public/string_t.h"
    "../../public/tier0/dbg.h"
    "../../public/tier0/fasttimer.h"
    "../../public/tier0/memoverride.cpp"
    "../../public/tier0/platform.h"
    "../../public/utlbuffer.cpp"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlvector.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../common/cmdlib.cpp"
    "../common/cmdlib.h"
    "../hlfaceposer/phonemeconverter.cpp"
    "../hlfaceposer/phonemeconverter.h"
    "../sapi51/include/sapi.h"
    "../sapi51/include/sapiddk.h"
    "../sapi51/include/spddkhlp.h"
    "../sapi51/include/spdebug.h"
    "../sapi51/include/sperror.h"
    "../sapi51/include/sphelper.h"
    "extractor_utils.cpp"
    "phonemeextractor.cpp"
    "phonemeextractor.h"
#    "phonemeextractor_ims.cpp"
    "talkback.h"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "phonemeextractor"
        TARGET_NAME_RELEASE  "phonemeextractor"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "phonemeextractor"
        TARGET_NAME_RELEASE  "phonemeextractor"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "phonemeextractor"
        ARCHIVE_OUTPUT_NAME_RELEASE  "phonemeextractor"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "phonemeextractor"
        ARCHIVE_OUTPUT_NAME_RELEASE  "phonemeextractor"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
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
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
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
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "PHONEMEEXTRACTOR_EXPORTS;"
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
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG:FULL;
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
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\phonemeextractors\\phonemeextractor.dll;..\\..\\..\\bin\\phonemeextractors\\phonemeextractor.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\phonemeextractors\\phonemeextractor.dll;..\\..\\..\\bin\\phonemeextractors\\phonemeextractor.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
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
            "talkback_dd;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "talkback_rd;"
            "odbc32;"
            "odbccp32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "talkback_dd;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "talkback_rd;"
            "odbc32;"
            "odbccp32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")



























set(PROJECT_NAME phonemeextractor_ims)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "ims_helper.h"
#    "talkback.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/amd3dx.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basetypes.h"
    "../../public/characterset.cpp"
    "../../public/characterset.h"
    "../../public/commonmacros.h"
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_helpers.h"
    "../../public/filesystem_tools.cpp"
    "../../public/filesystem_tools.h"
    "../../public/interface.cpp"
    "../../public/interface.h"
    "../../public/mathlib.cpp"
    "../../public/mathlib.h"
    "../../public/protected_things.h"
    "../../public/sentence.cpp"
    "../../public/sentence.h"
    "../../public/string_t.h"
    "../../public/tier0/dbg.h"
    "../../public/tier0/fasttimer.h"
    "../../public/tier0/memoverride.cpp"
    "../../public/tier0/platform.h"
    "../../public/utlbuffer.cpp"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlvector.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../common/cmdlib.cpp"
    "../common/cmdlib.h"
    "../hlfaceposer/phonemeconverter.cpp"
    "../hlfaceposer/phonemeconverter.h"
    "../sapi51/include/sapi.h"
    "../sapi51/include/sapiddk.h"
    "../sapi51/include/spddkhlp.h"
    "../sapi51/include/spdebug.h"
    "../sapi51/include/sperror.h"
    "../sapi51/include/sphelper.h"
    "extractor_utils.cpp"
#    "phonemeextractor.cpp"
    "phonemeextractor.h"
    "phonemeextractor_ims.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "phonemeextractor_ims"
        TARGET_NAME_RELEASE  "phonemeextractor_ims"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "phonemeextractor_ims"
        TARGET_NAME_RELEASE  "phonemeextractor_ims"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/DebugIMS"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/ReleaseIMS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/DebugIMS"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/ReleaseIMS"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./DebugIMS"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./ReleaseIMS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./DebugIMS"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./ReleaseIMS"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "phonemeextractor_ims"
        ARCHIVE_OUTPUT_NAME_RELEASE  "phonemeextractor_ims"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "phonemeextractor_ims"
        ARCHIVE_OUTPUT_NAME_RELEASE  "phonemeextractor_ims"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include"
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
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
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
            "PHONEMEEXTRACTOR_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "PHONEMEEXTRACTOR_EXPORTS;"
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
                /NODEFAULTLIB:LIBCMTD.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmt;
                /NOLOGO;
                /DEBUG:FULL;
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
                /NODEFAULTLIB:LIBCMTD.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmt;
                /NOLOGO;
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\phonemeextractors\\phonemeextractor_ims.dll;..\\..\\..\\bin\\phonemeextractors\\phonemeextractor_ims.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\phonemeextractors\\phonemeextractor_ims.dll;..\\..\\..\\bin\\phonemeextractors\\phonemeextractor_ims.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist ..\\..\\..\\bin\\phonemeextractors\\ mkdir ..\\..\\..\\bin\\phonemeextractors\\
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\phonemeextractors
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\phonemeextractors\\${TARGET_NAME}.pdb"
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
            "msvcrt;"
            "msvcmrt;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "msvcrt;"
            "msvcmrt;"
            "odbc32;"
            "odbccp32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "msvcrt;"
            "msvcmrt;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "msvcrt;"
            "msvcmrt;"
            "odbc32;"
            "odbccp32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

