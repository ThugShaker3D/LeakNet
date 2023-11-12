set(PROJECT_NAME vphysics)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../public/datamap.h"
    "../public/filesystem_helpers.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics/vehicles.h"
    "../public/vphysics_interface.h"
    "convert.h"
    "linear_solver.h"
    "physics_airboat.h"
    "physics_constraint.h"
    "physics_controller_raycast_vehicle.h"
    "physics_environment.h"
    "physics_fluid.h"
    "physics_material.h"
    "physics_motioncontroller.h"
    "physics_object.h"
    "physics_shadow.h"
    "physics_spring.h"
    "physics_trace.h"
    "physics_vehicle.h"
    "vcollide_parse_private.h"
    "vphysics_internal.h"
    "vphysics_saverestore.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../public/characterset.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/utlsymbol.cpp"
    "convert.cpp"
    "main.cpp"
    "physics_airboat.cpp"
    "physics_collide.cpp"
    "physics_constraint.cpp"
    "physics_controller_raycast_vehicle.cpp"
    "physics_environment.cpp"
    "physics_fluid.cpp"
    "physics_material.cpp"
    "physics_motioncontroller.cpp"
    "physics_object.cpp"
    "physics_shadow.cpp"
    "physics_spring.cpp"
    "physics_vehicle.cpp"
    "trace.cpp"
    "vcollide_parse.cpp"
    "vphysics_saverestore.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Physics")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vphysics"
        TARGET_NAME_RELEASE  "vphysics"
        TARGET_NAME_TEMPLATE "vphysics"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vphysics"
        TARGET_NAME_RELEASE  "vphysics"
        TARGET_NAME_TEMPLATE "vphysics"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "vphysics"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vphysics"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "vphysics"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vphysics"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vphysics"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "vphysics"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_intern;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_collision;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_physics;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_surface_manager;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_utility;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_controller;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_compact_builder;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana/havok;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_intern;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_collision;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_physics;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_surface_manager;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_utility;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_controller;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_compact_builder;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana/havok;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "DEBUG;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WIN32;"
        "WIN32;"
        "_USRDLL;"
        "VPHYSICS_EXPORTS;"
        "ENABLE_IVP_MOPP;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WINDOWS;"
        "HAVANA_CONSTRAINTS;"
        "HAVOK_MOPP;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "DEBUG;"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WIN32;"
        "WIN32;"
        "_USRDLL;"
        "VPHYSICS_EXPORTS;"
        "ENABLE_IVP_MOPP;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WINDOWS;"
        "HAVANA_CONSTRAINTS;"
        "HAVOK_MOPP;"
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
                /GL;
                /GF;
                /Oy;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /GL;
                /GF;
                /Oy;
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
                /GL;
                /GF;
                /Oy;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /GL;
                /GF;
                /Oy;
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
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            /NODEFAULTLIB:libc.lib;
            /NODEFAULTLIB:libcp.lib;
            /NOLOGO;
            /SAFESEH:NO;
            /SUBSYSTEM:CONSOLE
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            /NODEFAULTLIB:libc.lib;
            /NODEFAULTLIB:libcp.lib;
            /NOLOGO;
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
        OUTPUT "..\\..\\bin\\vphysics.dll;..\\..\\bin\\vphysics.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMENT "Copying to Game Directory"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\vphysics.dll;..\\..\\bin\\vphysics.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\bin\\vphysics.dll attrib -r ..\\..\\bin\\vphysics.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vphysics.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}vphysics.pdb" copy "${OUTPUT_DIRECTORY}vphysics.pdb" ..\\..\\bin\\vphysics.pdb
        COMMENT "Copying to Game Directory"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    havana_constraints
    hk_base
    hk_math
    ivp_compactbuilder
    ivp_physics
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/obj/win32_release"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_library/win32_release"
        ">"
        "$<$<CONFIG:Template>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_library/win32_release"
        ">"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana/hk_library/win32/release/"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/obj/win32_release"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_library/win32_release"
        ">"
        "$<$<CONFIG:Template>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_library/win32_release"
        ">"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/havana/hk_library/win32/release/"
    )
endif()

