set(PROJECT_NAME studiomdl)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../common/optimize.h"
    "../../game_shared/bone_setup.h"
    "../../public/amd3dx.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basehandle.h"
    "../../public/basetypes.h"
    "../../public/bspflags.h"
    "../../public/characterset.h"
    "../../public/cmodel.h"
    "../../public/collisionutils.h"
    "../../public/commonmacros.h"
    "../../public/const.h"
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.h"
    "../../public/filesystem_tools.h"
    "../../public/gametrace.h"
    "../../public/ihandleentity.h"
    "../../public/interface.h"
    "../../public/istudiorender.h"
    "../../public/materialsystem/imaterial.h"
    "../../public/materialsystem/imaterialsystem.h"
    "../../public/materialsystem/imaterialvar.h"
    "../../public/materialsystem/materialsystem_config.h"
    "../../public/mathlib.h"
    "../../public/phyfile.h"
    "../../public/physdll.h"
    "../../public/protected_things.h"
    "../../public/string_t.h"
    "../../public/studio.h"
    "../../public/tier0/dbg.h"
    "../../public/tier0/fasttimer.h"
    "../../public/tier0/platform.h"
    "../../public/tier0/vprof.h"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlsymbol.h"
    "../../public/utlvector.h"
    "../../public/vcollide.h"
    "../../public/vcollide_parse.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vector4d.h"
    "../../public/vphysics/constraints.h"
    "../../public/vphysics_interface.h"
    "../../public/vstdlib/random.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../common/cmdlib.h"
    "../common/mstristrip.h"
    "../common/scriplib.h"
    "../nvtristriplib/nvtristrip.h"
    "collisionmodel.h"
    "filebuffer.h"
    "hardwarematrixstate.h"
    "hardwarevertexcache.h"
    "matsys.h"
    "perfstats.h"
    "studiomdl.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../game_shared/bone_setup.cpp"
    "../../public/characterset.cpp"
    "../../public/collisionutils.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_tools.cpp"
    "../../public/interface.cpp"
    "../../public/mathlib.cpp"
    "../../public/physdll.cpp"
    "../../public/utlbuffer.cpp"
    "../common/cmdlib.cpp"
    "../common/mstristrip.cpp"
    "../common/scriplib.cpp"
    "collisionmodel.cpp"
    "hardwarematrixstate.cpp"
    "hardwarevertexcache.cpp"
    "matsys.cpp"
    "mrmsupport.cpp"
    "optimize.cpp"
    "perfstats.cpp"
    "simplify.cpp"
    "studiomdl.cpp"
    "UnifyLODs.cpp"
    "v1support.cpp"
    "write.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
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
        TARGET_NAME_DEBUG    "studiomdl"
        TARGET_NAME_RELEASE  "studiomdl"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "studiomdl"
        TARGET_NAME_RELEASE  "studiomdl"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../nvtristriplib;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../nvtristriplib;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../nvtristriplib;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../nvtristriplib;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_DEBUG;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "NDEBUG;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "_DEBUG;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "_CONSOLE;"
            "PROTECTED_THINGS_DISABLE;"
            "NDEBUG;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS"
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
                /NODEFAULTLIB:libc.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
                /NOLOGO;
                /DEBUG;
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
                /NODEFAULTLIB:libc.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\..\\bin\\studiomdl.exe;..\\..\\..\\bin\\studiomdl.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\studiomdl.exe attrib -r ..\\..\\..\\bin\\studiomdl.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\studiomdl.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\studiomdl.exe attrib -r ..\\..\\..\\bin\\studiomdl.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\studiomdl.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "copy to ..\\..\\..\\bin\\studiomdl.exe"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\studiomdl.exe;..\\..\\..\\bin\\studiomdl.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\studiomdl.exe attrib -r ..\\..\\..\\bin\\studiomdl.exe
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\studiomdl.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\studiomdl.exe attrib -r ..\\..\\..\\bin\\studiomdl.exe
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\studiomdl.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMENT "copy to ..\\..\\..\\bin\\studiomdl.exe"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    NVTriStripLib
    tier0
    vphysics
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PRIVATE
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
    target_link_directories(${PROJECT_NAME} PRIVATE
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

