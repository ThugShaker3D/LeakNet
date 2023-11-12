set(PROJECT_NAME vrad_dll)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "notes.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "../../common/disp_powerinfo.h"
    "../../common/ivraddll.h"
    "../../public/bitbuf.h"
    "../../public/bsptreedata.h"
    "../../public/checksum_md5.h"
    "../../Public/dbg/dbg.h"
    "../../public/imageloader.h"
    "../../public/interface.h"
    "../../public/iscratchpad3d.h"
    "../../public/physdll.h"
    "../../public/tgaloader.h"
    "../../public/trace.h"
    "../../public/utldict.h"
    "../../public/vtf/vtf.h"
    "../common/ISQLDBReplyTarget.h"
    "../common/mpi_stats.h"
    "../common/MySqlDatabase.h"
    "../vmpi/messbuf.h"
    "../vmpi/vmpi_defs.h"
    "../vmpi/vmpi_dispatch.h"
    "../vmpi/vmpi_distribute_work.h"
    "../vmpi/vmpi_filesystem.h"
    "disp_vrad.h"
    "iincremental.h"
    "incremental.h"
    "lightmap.h"
    "macro_texture.h"
    "mpivrad.h"
    "radial.h"
    "vismat.h"
    "vrad.h"
    "vrad_dispcoll.h"
    "vraddll.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Header_Files__Common_Header_Files
    "../../common/disp_common.h"
    "../../common/disp_vertindex.h"
    "../../common/dispcoll_common.h"
    "../../common/optimize.h"
    "../common/messagemgr.h"
    "../common/tcpsocket.h"
    "../common/threadhelpers.h"
    "../vmpi/mysql_wrapper.h"
)
source_group("Header Files\\Common Header Files" FILES ${Header_Files__Common_Header_Files})

set(Header_Files__Public_Header_Files
    "../../common/builddisp.h"
    "../../public/amd3dx.h"
    "../../public/anorms.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basetypes.h"
    "../../public/bitvec.h"
    "../../public/bspfile.h"
    "../../public/bspflags.h"
    "../../public/bumpvects.h"
    "../../public/characterset.h"
    "../../public/checksum_crc.h"
    "../../public/chunkfile.h"
    "../../public/cmodel.h"
    "../../public/collisionutils.h"
    "../../public/commonmacros.h"
    "../../public/filesystem.h"
    "../../public/gamebspfile.h"
    "../../public/mathlib.h"
    "../../public/mpi/mpi.h"
    "../../public/mpi/mpi_errno.h"
    "../../public/mpi/MPIDEFS.H"
    "../../public/mpi/MPIO.H"
    "../../public/phyfile.h"
    "../../public/plane.h"
    "../../public/platform/fasttimer.h"
    "../../public/platform/platform.h"
    "../../public/scratchpad3d.h"
    "../../public/ScratchPadUtils.h"
    "../../public/studio.h"
    "../../public/terrainmod.h"
    "../../public/tokenreader.h"
    "../../public/utlbuffer.h"
    "../../public/utlhash.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlsymbol.h"
    "../../public/utlvector.h"
    "../../public/vcollide.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vector4d.h"
    "../../public/vmatrix.h"
    "../../public/vphysics_interface.h"
    "../../public/vplane.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../../public/wadtypes.h"
    "../../public/worldsize.h"
    "../common/bsplib.h"
    "../common/cmdlib.h"
    "../common/map_shared.h"
    "../common/pacifier.h"
    "../common/polylib.h"
    "../common/scriplib.h"
    "../common/threads.h"
)
source_group("Header Files\\Public Header Files" FILES ${Header_Files__Public_Header_Files})

set(Source_Files
    "../../common/disp_common.cpp"
    "../../common/disp_powerinfo.cpp"
    "../../public/bsptreedata.cpp"
    "../../public/imageloader.cpp"
    "../../public/interface.cpp"
    "../../public/physdll.cpp"
    "../../public/tgaloader.cpp"
    "../../public/vmatrix.cpp"
    "../common/mpi_stats.cpp"
    "../common/MySqlDatabase.cpp"
    "../common/pacifier.cpp"
    "../common/utilmatlib.cpp"
    "../common/vmpi_tools_shared.cpp"
    "../common/vmpi_tools_shared.h"
    "../vmpi/vmpi_distribute_work.cpp"
    "disp_vrad.cpp"
    "incremental.cpp"
    "lightmap.cpp"
    "macro_texture.cpp"
    "mpivrad.cpp"
    "radial.cpp"
    "samplehash.cpp"
    "trace.cpp"
    "vismat.cpp"
    "vrad.cpp"
    "vrad_dispcoll.cpp"
    "vraddetailprops.cpp"
    "vraddisps.cpp"
    "vraddll.cpp"
    "vradstaticprops.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__Common_Files
    "../../common/builddisp.cpp"
    "../../common/dispcoll_common.cpp"
    "../../public/bumpvects.cpp"
    "../../public/chunkfile.cpp"
    "../../public/tokenreader.cpp"
    "../common/bsplib.cpp"
    "../common/cmdlib.cpp"
    "../common/map_shared.cpp"
    "../common/polylib.cpp"
    "../common/scriplib.cpp"
    "../common/threads.cpp"
    "../vmpi/mysql_wrapper.cpp"
)
source_group("Source Files\\Common Files" FILES ${Source_Files__Common_Files})

set(Source_Files__Public_Files
    "../../public/bitbuf.cpp"
    "../../public/characterset.cpp"
    "../../public/checksum_crc.cpp"
    "../../public/checksum_md5.cpp"
    "../../public/collisionutils.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/mathlib.cpp"
    "../../public/scratchpad3d.cpp"
    "../../public/ScratchPadUtils.cpp"
    "../../public/utlbuffer.cpp"
    "../../public/utlsymbol.cpp"
)
source_group("Source Files\\Public Files" FILES ${Source_Files__Public_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Header_Files__Common_Header_Files}
    ${Header_Files__Public_Header_Files}
    ${Source_Files}
    ${Source_Files__Common_Files}
    ${Source_Files__Public_Files}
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
        TARGET_NAME_DEBUG    "vrad_dll"
        TARGET_NAME_RELEASE  "vrad_dll"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vrad_dll"
        TARGET_NAME_RELEASE  "vrad_dll"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./vrad___Win32_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vrad"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vrad"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vrad"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vrad"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/mysqlpp/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/mysqlpp/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/mysqlpp/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/mysqlpp/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vmpi/mysql/include"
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
            "_WIN32;"
            "_USRDLL;"
            "WIN32;"
            "_WINDOWS;"
            "MPI;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "_USRDLL;"
            "WIN32;"
            "_WINDOWS;"
            "MPI;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "_WIN32;"
            "_USRDLL;"
            "WIN32;"
            "_WINDOWS;"
            "MPI;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "_USRDLL;"
            "WIN32;"
            "_WINDOWS;"
            "MPI;"
            "PROTECTED_THINGS_DISABLE;"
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
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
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
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /FAs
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
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmtd.lib;
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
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
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcmtd.lib;
                /NODEFAULTLIB:libc;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\..\\bin\\$(TargetName).dll;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).dll;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\mysqlpp\\mysql\\lib\\libmysql.dll" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\libmysql.dll"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.dll" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "..\\..\\..\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "Copying"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vmpi
    vphysics
    vstdlib
    vtf
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "ws2_32"
        ">"
        "$<$<CONFIG:Release>:"
            "ws2_32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "ws2_32"
        ">"
        "$<$<CONFIG:Release>:"
            "ws2_32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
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
    target_link_directories(${PROJECT_NAME} PUBLIC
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

