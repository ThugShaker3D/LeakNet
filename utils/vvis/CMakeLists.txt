set(PROJECT_NAME vvis_dll)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../public/amd3dx.h"
    "../../public/basetypes.h"
    "../../public/bspfile.h"
    "../../public/bspflags.h"
    "../../public/bsptreedata.h"
    "../../public/bumpvects.h"
    "../../public/checksum_crc.h"
    "../../public/checksum_md5.h"
    "../../public/cmodel.h"
    "../../public/commonmacros.h"
    "../../Public/dbg/dbg.h"
    "../../public/gamebspfile.h"
    "../../public/mathlib.h"
    "../../public/plane.h"
    "../../public/platform/fasttimer.h"
    "../../public/platform/platform.h"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlsymbol.h"
    "../../public/utlvector.h"
    "../../public/vcollide.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../../public/wadtypes.h"
    "../common/bsplib.h"
    "../common/cmdlib.h"
    "../common/ISQLDBReplyTarget.h"
    "../common/ivvisdll.h"
    "../common/MySqlDatabase.h"
    "../common/pacifier.h"
    "../common/scriplib.h"
    "../common/threads.h"
    "../vmpi/vmpi_distribute_work.h"
    "mpivis.h"
    "vis.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/characterset.cpp"
    "../../public/checksum_crc.cpp"
    "../../public/checksum_md5.cpp"
    "../../public/collisionutils.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/interface.cpp"
    "../../public/mathlib.cpp"
    "../../public/utlbuffer.cpp"
    "../../public/utlsymbol.cpp"
    "../common/bsplib.cpp"
    "../common/cmdlib.cpp"
    "../common/mpi_stats.cpp"
    "../common/MySqlDatabase.cpp"
    "../common/pacifier.cpp"
    "../common/scriplib.cpp"
    "../common/threads.cpp"
    "../common/vmpi_tools_shared.cpp"
    "../vmpi/mysql_wrapper.cpp"
    "../vmpi/vmpi_distribute_work.cpp"
    "flow.cpp"
    "mpivis.cpp"
    "vvis.cpp"
    "WaterDist.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(junk
    "../../public/mpi/mpi.h"
    "../../public/mpi/mpi_errno.h"
    "../../public/mpi/MPIDEFS.H"
    "../../public/mpi/MPIO.H"
)
source_group("junk" FILES ${junk})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
    ${junk}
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
        TARGET_NAME_DEBUG    "vvis_dll"
        TARGET_NAME_RELEASE  "vvis_dll"
        TARGET_NAME_TEMPLATE "vvis_dll"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vvis_dll"
        TARGET_NAME_RELEASE  "vvis_dll"
        TARGET_NAME_TEMPLATE "vvis_dll"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "vvis"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vvis"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "vvis"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vvis"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vvis"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "vvis"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "WINDOWS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_WINDOWS"
        ">"
        "_WIN32;"
        "_USRDLL;"
        "WIN32;"
        "MPI;"
        "PROTECTED_THINGS_DISABLE;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "WINDOWS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "_WINDOWS"
        ">"
        "_WIN32;"
        "_USRDLL;"
        "WIN32;"
        "MPI;"
        "PROTECTED_THINGS_DISABLE;"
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
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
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
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmtd.lib;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcmtd.lib;
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /DEBUG;
            /SAFESEH:NO;
            /SUBSYSTEM:CONSOLE
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmtd.lib;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcmtd.lib;
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /DEBUG;
            /SAFESEH:NO;
            /SUBSYSTEM:CONSOLE
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).dll;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND $<CONFIG:Template> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).dll;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND $<CONFIG:Template> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vmpi
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32"
        ">"
        "ws2_32"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32"
        ">"
        "ws2_32"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common"
    )
endif()

