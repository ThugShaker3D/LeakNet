set(PROJECT_NAME sqldb_mysql)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../public/interface.h"
    "MySqlDatabase.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/interface.cpp"
    "../../public/mempool.cpp"
    "../common/CompletionEvent.cpp"
    "MySqlDatabase.cpp"
    "MySqlDistroDatabase.cpp"
    "MySqlUserDatabase.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Side Projects/Tracker")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "sqldb_mysql"
        TARGET_NAME_RELEASE  "sqldb_mysql"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "sqldb_mysql"
        TARGET_NAME_RELEASE  "sqldb_mysql"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "sqldb_mysql"
        ARCHIVE_OUTPUT_NAME_RELEASE  "sqldb_mysql"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "sqldb_mysql"
        ARCHIVE_OUTPUT_NAME_RELEASE  "sqldb_mysql"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysqlpp/mysql/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysqlpp/lib"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysql/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysql/mysql/include"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysqlpp/mysql/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysqlpp/lib"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysql/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../utils/mysql/mysql/include"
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
            "SQLDB_MYSQL_EXPORTS;"
            "MYSQLPP_MAKING_DLL;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "SQLDB_MYSQL_EXPORTS;"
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
            "SQLDB_MYSQL_EXPORTS;"
            "MYSQLPP_MAKING_DLL;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "SQLDB_MYSQL_EXPORTS;"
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
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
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
                /NOLOGO;
                /DEBUG;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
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
        OUTPUT "..\\..\\..\\TrackerServer\\$(TargetName)$(TargetExt);..\\..\\..\\TrackerServer\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\utils\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\libmysql.dll"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\${TARGET_NAME}.$ENV{TargetExt}"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\TrackerServer\\$(TargetName)$(TargetExt);..\\..\\..\\TrackerServer\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\TrackerServer\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\utils\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\libmysql.dll"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\TrackerServer\\${TARGET_NAME}.$ENV{TargetExt}"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    mysqlpp
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "$(ProjectDir)..\\..\\lib\\common\\libmysql;"
            "wsock32;"
            "$(ProjectDir)..\\..\\lib\\common\\mysqlpp;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "..\\..\\utils\\mysql\\lib\\mysql++;"
            "odbc32;"
            "odbccp32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "$(ProjectDir)..\\..\\lib\\common\\libmysql;"
            "wsock32;"
            "$(ProjectDir)..\\..\\lib\\common\\mysqlpp;"
            "odbc32;"
            "odbccp32"
        ">"
        "$<$<CONFIG:Release>:"
            "..\\..\\utils\\mysql\\lib\\mysql++;"
            "odbc32;"
            "odbccp32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/mysqlpp/lib"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/mysqlpp/lib"
        ">"
    )
endif()

