set(PROJECT_NAME stdshader_dbg)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "stdshader_dbg.txt"
)
source_group("" FILES ${no_group_source_files})

set(Shaders
    "BumpmappedLightmap.vsh"
    "BumpmappedLightmap_LightingOnly_OverBright1.psh"
    "BumpmappedLightmap_LightingOnly_OverBright2.psh"
    "debugtangentspace.vsh"
    "fillrate.psh"
    "fillrate.vsh"
    "LightingOnly.vsh"
    "LightmappedGeneric_LightingOnly.vsh"
    "LightmappedGeneric_LightingOnly_Overbright1.psh"
    "LightmappedGeneric_LightingOnly_Overbright2.psh"
    "UnlitGeneric.psh"
    "UnlitGeneric.vsh"
    "UnlitGeneric_LightingOnly.vsh"
    "UnlitGeneric_NoTexture.psh"
    "vertexlit_and_unlit_generic_vs20.fxc"
    "vertexlit_lighting_only_ps20.fxc"
    "VertexLitGeneric_DiffBumpLightingOnly_TwentyPercent_Overbright1.psh"
    "VertexLitGeneric_DiffBumpLightingOnly_TwentyPercent_Overbright2.psh"
    "VertexLitGeneric_DiffBumpTimesBase.vsh"
    "vertexlitgeneric_lightingonly_overbright1.psh"
    "vertexlitgeneric_lightingonly_overbright2.psh"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "BaseVSShader.cpp"
    "BaseVSShader.h"
    "debugbumpedlightmap.cpp"
    "debugbumpedvertexlit.cpp"
    "debugfbtexture.cpp"
    "debuglightingonly.cpp"
    "debuglightmap.cpp"
    "debugluxel.cpp"
    "debugmodifyvertex.cpp"
    "debugnormalmap.cpp"
    "debugsoftwarevertexshader.cpp"
    "debugtangentspace.cpp"
    "debugunlit.cpp"
    "debugvertexlit.cpp"
    "fillrate.cpp"
    "fillrate_dx6.cpp"
    "stdshader_dbg.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dbg"
        TARGET_NAME_RELEASE  "stdshader_dbg"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dbg"
        TARGET_NAME_RELEASE  "stdshader_dbg"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dbg"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dbg"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dbg"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dbg"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dbg"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dbg"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dbg"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dbg"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dbg"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dbg"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dbg"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dbg"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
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
            "_DEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DBG_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DBG_DLL_EXPORT;"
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
            "fopen=dont_use_fopen;"
            "STDSHADER_DBG_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DBG_DLL_EXPORT;"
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
                /DEBUG:FULL;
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
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\stdshader_dbg.dll;..\\..\\..\\bin\\stdshader_dbg.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dbg.dll attrib -r ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" ..\\..\\..\\bin\\stdshader_dbg.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dbg.dll attrib -r ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" ..\\..\\..\\bin\\stdshader_dbg.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dbg.dll;..\\..\\..\\bin\\stdshader_dbg.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dbg.dll attrib -r ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" ..\\..\\..\\bin\\stdshader_dbg.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dbg.dll attrib -r ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dbg.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dbg.pdb" ..\\..\\..\\bin\\stdshader_dbg.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
endif()



























set(PROJECT_NAME stdshader_dx6)

################################################################################
# Source groups
################################################################################
set(Source_Files
    "../../public/tier0/memoverride.cpp"
    "basetimesmod2xenvmap.cpp"
    "cloud.cpp"
    "decalbasetimeslightmapalphablendselfillum.cpp"
    "decalmodulate.cpp"
    "eyeball.cpp"
    "fogsurface.cpp"
    "lightmappedgeneric_dx6.cpp"
    "lightmappedtwotexture.cpp"
    "modulate_dx6.cpp"
    "shadow_dx6.cpp"
    "shadowbuild_dx6.cpp"
    "sky_dx6.cpp"
    "skyfog.cpp"
    "sprite_dx6.cpp"
    "unlitgeneric_dx6.cpp"
    "unlittwotexture_dx6.cpp"
    "vertexlitgeneric_dx6.cpp"
    "viewalpha.cpp"
    "volumetricfog.cpp"
    "water_dx60.cpp"
    "worldtwotextureblend.cpp"
    "worldvertextransition_dx6.cpp"
    "writez_dx6.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx6"
        TARGET_NAME_RELEASE  "stdshader_dx6"
        TARGET_NAME_TEMPLATE "stdshader_dx6"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx6"
        TARGET_NAME_RELEASE  "stdshader_dx6"
        TARGET_NAME_TEMPLATE "stdshader_dx6"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx6"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx6"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx6"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx6"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx6"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx6"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx6"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_dx6"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx6"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx6"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_dx6"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "STDSHADER_DX6_DLL_EXPORT;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "STDSHADER_DX6_DLL_EXPORT;"
        "_WIN32;"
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx6.dll;..\\..\\..\\bin\\stdshader_dx6.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx6.dll;..\\..\\..\\bin\\stdshader_dx6.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_dx6.dll attrib -r ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx6.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx6.pdb" ..\\..\\..\\bin\\stdshader_dx6.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
endif()



























set(PROJECT_NAME stdshader_dx7)

################################################################################
# Source groups
################################################################################
set(Source_Files
    "../../public/tier0/memoverride.cpp"
    "shatteredglass_dx7.cpp"
    "vertexlitgeneric_dx7.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx7"
        TARGET_NAME_RELEASE  "stdshader_dx7"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx7"
        TARGET_NAME_RELEASE  "stdshader_dx7"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx7"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dx7"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx7"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dx7"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx7"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dx7"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx7"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_dx7"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx7"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx7"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx7"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx7"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
        ">"
        "$<$<CONFIG:Release>:"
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
            "_DEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DX7_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DX7_DLL_EXPORT;"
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
            "fopen=dont_use_fopen;"
            "STDSHADER_DX7_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DX7_DLL_EXPORT;"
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
                /DEBUG:FULL;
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
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\stdshader_dx7.dll;..\\..\\..\\bin\\stdshader_dx7.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx7.dll attrib -r ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" ..\\..\\..\\bin\\stdshader_dx7.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx7.dll attrib -r ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" ..\\..\\..\\bin\\stdshader_dx7.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx7.dll;..\\..\\..\\bin\\stdshader_dx7.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx7.dll attrib -r ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" ..\\..\\..\\bin\\stdshader_dx7.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx7.dll attrib -r ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx7.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx7.pdb" ..\\..\\..\\bin\\stdshader_dx7.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    stdshader_dx6
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
endif()



























set(PROJECT_NAME stdshader_dx8)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "../../devtools/bin/psh_prep.pl"
    "../../devtools/bin/vsh_prep.pl"
    "stdshader_dx8.txt"
)
source_group("" FILES ${no_group_source_files})

set(Shaders
    "alienscale_overbright2_ps11.psh"
    "alienscale_overbright2_ps14.psh"
    "alienscale_ps11.psh"
    "alienscale_ps14.psh"
    "alienscale_vs11.vsh"
    "alienscale_vs14.vsh"
    "basetimeslightmapwet.psh"
    "basetimeslightmapwet.vsh"
    "BumpmappedEnvmap.psh"
    "BumpmappedEnvmap.vsh"
    "BumpmappedLightmap_OverBright1.psh"
    "BumpmappedLightmap_OverBright2.psh"
    "Cable.psh"
    "Cable.vsh"
    "Eyes.psh"
    "eyes.vsh"
    "Eyes_Overbright2.psh"
    "glowwarp.vsh"
    "HotSpotGlow.vsh"
    "JellyFish.psh"
    "JellyFish.vsh"
    "Jojirium.vsh"
    "LightmappedGeneric.psh"
    "LightmappedGeneric.vsh"
    "LightmappedGeneric_BaseAlphaMaskedEnvMapV2.psh"
    "LightmappedGeneric_BaseTexture.psh"
    "LightmappedGeneric_BaseTexture.vsh"
    "lightmappedgeneric_basetextureblend.psh"
    "LightmappedGeneric_BaseTextureBlend.vsh"
    "LightmappedGeneric_BumpmappedEnvmap.psh"
    "LightmappedGeneric_BumpmappedEnvmap.vsh"
    "LightmappedGeneric_BumpmappedEnvmap_ps14.psh"
    "LightmappedGeneric_BumpmappedEnvmap_ps14.vsh"
    "LightmappedGeneric_BumpmappedLightmap.psh"
    "LightmappedGeneric_BumpmappedLightmap.vsh"
    "LightmappedGeneric_Detail.psh"
    "LightmappedGeneric_Detail.vsh"
    "LightmappedGeneric_DetailNoTexture.psh"
    "LightmappedGeneric_DetailSelfIlluminated.psh"
    "LightmappedGeneric_DetailVertexColor.vsh"
    "LightmappedGeneric_EnvMap.vsh"
    "LightmappedGeneric_EnvMapCameraSpace.vsh"
    "LightmappedGeneric_EnvMapCameraSpaceVertexColor.vsh"
    "LightmappedGeneric_EnvMapNoTexture.psh"
    "LightmappedGeneric_EnvMapSphere.vsh"
    "LightmappedGeneric_EnvMapSphereVertexColor.vsh"
    "LightmappedGeneric_EnvMapV2.psh"
    "LightmappedGeneric_EnvMapVertexColor.vsh"
    "LightmappedGeneric_MaskedEnvMapNoTexture.psh"
    "LightmappedGeneric_MaskedEnvMapV2.psh"
    "LightmappedGeneric_MultiplyByLighting.psh"
    "LightmappedGeneric_MultiplyByLightingNoTexture.psh"
    "LightmappedGeneric_MultiplyByLightingSelfIllum.psh"
    "LightmappedGeneric_NoTexture.psh"
    "LightmappedGeneric_SelfIlluminated.psh"
    "LightmappedGeneric_SelfIlluminatedEnvMapV2.psh"
    "LightmappedGeneric_SelfIlluminatedMaskedEnvMapV2.psh"
    "LightmappedGeneric_VertexColor.vsh"
    "LightmappedTranslucentTexture.psh"
    "LightmappedTranslucentTexture.vsh"
    "Modulate_ps11.psh"
    "overlay_fit_ps11.psh"
    "overlay_fit_vs11.vsh"
    "ParticleSphere.vsh"
    "predator.psh"
    "predator.vsh"
    "Refract_model_vs11.vsh"
    "Refract_ps11.psh"
    "Refract_world_vs11.vsh"
    "ScreenSpaceEffect.vsh"
    "Shadow.psh"
    "shadow_ps14.psh"
    "shadow_vs14.vsh"
    "ShadowBuildTexture.psh"
    "ShadowModel.psh"
    "ShadowModel.vsh"
    "SpriteRenderNormal.psh"
    "SpriteRenderTransAdd.psh"
    "SpriteRenderTransColor.psh"
    "Teeth.vsh"
    "UnlitGeneric.psh"
    "UnlitGeneric.vsh"
    "UnlitGeneric_BaseAlphaMaskedEnvMap.psh"
    "UnlitGeneric_Detail.psh"
    "UnlitGeneric_Detail.vsh"
    "UnlitGeneric_DetailBaseAlphaMaskedEnvMap.psh"
    "UnlitGeneric_DetailEnvMap.psh"
    "UnlitGeneric_DetailEnvMap.vsh"
    "UnlitGeneric_DetailEnvMapCameraSpace.vsh"
    "UnlitGeneric_DetailEnvMapCameraSpaceVertexColor.vsh"
    "UnlitGeneric_DetailEnvMapMask.psh"
    "UnlitGeneric_DetailEnvMapMaskNoTexture.psh"
    "UnlitGeneric_DetailEnvMapNoTexture.psh"
    "UnlitGeneric_DetailEnvMapSphere.vsh"
    "UnlitGeneric_DetailEnvMapSphereVertexColor.vsh"
    "UnlitGeneric_DetailEnvMapVertexColor.vsh"
    "UnlitGeneric_DetailNoTexture.psh"
    "UnlitGeneric_DetailVertexColor.vsh"
    "UnlitGeneric_EnvMap.psh"
    "UnlitGeneric_EnvMap.vsh"
    "UnlitGeneric_EnvMapCameraSpace.vsh"
    "UnlitGeneric_EnvMapCameraSpaceVertexColor.vsh"
    "UnlitGeneric_EnvMapMask.psh"
    "UnlitGeneric_EnvMapMaskNoTexture.psh"
    "UnlitGeneric_EnvMapNoTexture.psh"
    "UnlitGeneric_EnvMapSphere.vsh"
    "UnlitGeneric_EnvMapSphereVertexColor.vsh"
    "UnlitGeneric_EnvMapVertexColor.vsh"
    "UnlitGeneric_LightingOnlyWorld.vsh"
    "UnlitGeneric_NoTexture.psh"
    "UnlitGeneric_VertexColor.vsh"
    "UnlitTwoTexture.psh"
    "UnlitTwoTexture.vsh"
    "UnlitTwoTexture_VertexColor.vsh"
    "VertexLitEnvMappedTexture.vsh"
    "VertexLitEnvMappedTexture_CameraSpace.vsh"
    "VertexLitEnvMappedTexture_SphereMap.vsh"
    "VertexLitGeneric.psh"
    "VertexLitGeneric_BaseAlphaMaskedEnvMapV2.psh"
    "VertexLitGeneric_Detail.psh"
    "VertexLitGeneric_Detail.vsh"
    "VertexLitGeneric_DetailBaseAlphaMaskedEnvMapV2.psh"
    "VertexLitGeneric_DetailEnvMap.vsh"
    "VertexLitGeneric_DetailEnvMapCameraSpace.vsh"
    "VertexLitGeneric_DetailEnvMapSphere.vsh"
    "VertexLitGeneric_DetailEnvMapV2.psh"
    "VertexLitGeneric_DetailMaskedEnvMapV2.psh"
    "VertexLitGeneric_DetailNoTexture.psh"
    "VertexLitGeneric_DetailSelfIlluminated.psh"
    "VertexLitGeneric_DetailSelfIlluminatedEnvMapV2.psh"
    "VertexLitGeneric_DetailSelfIlluminatedMaskedEnvMapV2.psh"
    "VertexLitGeneric_DiffBumpLightingOnly_Overbright1.psh"
    "VertexLitGeneric_DiffBumpLightingOnly_Overbright2.psh"
    "VertexLitGeneric_DiffBumpTimesBase.vsh"
    "VertexLitGeneric_DiffBumpTimesBase_Overbright1.psh"
    "VertexLitGeneric_DiffBumpTimesBase_Overbright1_Translucent.psh"
    "VertexLitGeneric_DiffBumpTimesBase_Overbright2.psh"
    "VertexLitGeneric_DiffBumpTimesBase_Overbright2_Translucent.psh"
    "VertexLitGeneric_EnvMapNoTexture.psh"
    "VertexLitGeneric_EnvmappedBumpmap_NoLighting.vsh"
    "VertexLitGeneric_EnvmappedBumpmap_NoLighting_ps14.vsh"
    "VertexLitGeneric_EnvmappedBumpmap_VertLit.vsh"
    "VertexLitGeneric_EnvmappedBumpmapV2.psh"
    "VertexLitGeneric_EnvmappedBumpmapV2_MultByAlpha.psh"
    "VertexLitGeneric_EnvmappedBumpmapV2_MultByAlpha_ps14.psh"
    "VertexLitGeneric_EnvmappedBumpmapV2_ps14.psh"
    "VertexLitGeneric_EnvMapV2.psh"
    "VertexLitGeneric_MaskedEnvMapNoTexture.psh"
    "VertexLitGeneric_MaskedEnvMapV2.psh"
    "VertexLitGeneric_NoTexture.psh"
    "VertexLitGeneric_SelfIlluminated.psh"
    "VertexLitGeneric_SelfIlluminatedEnvMapV2.psh"
    "VertexLitGeneric_SelfIlluminatedMaskedEnvMapV2.psh"
    "VertexLitGeneric_SelfIllumOnly.psh"
    "VertexLitGeneric_SelfIllumOnly.vsh"
    "VertexLitTexture.psh"
    "VertexLitTexture.vsh"
    "VertexLitTexture_Overbright2.psh"
    "Water_ps14.psh"
    "Water_ps14.vsh"
    "Water_vs11.vsh"
    "WaterCheap_ps11.psh"
    "WaterCheap_ps14.psh"
    "WaterCheap_vs11.vsh"
    "WaterCheap_vs14.vsh"
    "WaterReflect_ps11.psh"
    "WaterRefract_ps11.psh"
    "white.psh"
    "WorldTexture.psh"
    "WorldTexture.vsh"
    "WorldVertexAlpha.psh"
    "WorldVertexAlpha.vsh"
    "WorldVertexTransition.psh"
    "WorldVertexTransition.vsh"
    "WorldVertexTransition_BlendBase2.psh"
    "WorldVertexTransition_Micros.psh"
    "WorldVertexTransition_Micros.vsh"
    "WorldVertexTransition_Micros_EditMode.psh"
    "WriteEnvMapMaskToAlphaBuffer.psh"
    "writez.vsh"
    "WriteZWithHeightClipPlane.psh"
    "WriteZWithHeightClipPlane.vsh"
    "WriteZWithHeightClipPlane_World.vsh"
    "yuv.psh"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/bumpvects.cpp"
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "alienscale_dx8.cpp"
    "basetimeslightmapwet.cpp"
    "BaseVSShader.cpp"
    "BaseVSShader.h"
    "cable.cpp"
    "eyes.cpp"
    "gooinglass.cpp"
    "jellyfish.cpp"
    "jojirium.cpp"
    "lightmappedgeneric_dx8.cpp"
    "modulate.cpp"
    "overlay_fit.cpp"
    "particlesphere.cpp"
    "predator.cpp"
    "refract_dx80.cpp"
    "shadow_dx8.cpp"
    "shadowbuild.cpp"
    "shadowmodel.cpp"
    "sprite.cpp"
    "stdshader_dx8.cpp"
    "teeth_dx8.cpp"
    "unlitgeneric_dx8.cpp"
    "unlittwotexture.cpp"
    "vertexlitgeneric_dx8.cpp"
    "water_dx80.cpp"
    "water_dx81.cpp"
    "worldvertexalpha_dx8.cpp"
    "WorldVertexTransition_dx8.cpp"
    "writez.cpp"
    "yuv.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx8"
        TARGET_NAME_RELEASE  "stdshader_dx8"
        TARGET_NAME_TEMPLATE "stdshader_dx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx8"
        TARGET_NAME_RELEASE  "stdshader_dx8"
        TARGET_NAME_TEMPLATE "stdshader_dx8"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx8"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx8"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx8"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_dx8"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx8"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx8"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx8"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_dx8"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx8"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx8"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_dx8"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "STDSHADER_DX8_DLL_EXPORT;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "STDSHADER_DX8_DLL_EXPORT;"
        "_WIN32;"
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx8.dll;..\\..\\..\\bin\\stdshader_dx8.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx8.dll;..\\..\\..\\bin\\stdshader_dx8.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_dx8.dll attrib -r ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx8.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx8.pdb" ..\\..\\..\\bin\\stdshader_dx8.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    stdshader_dx7
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
endif()



























set(PROJECT_NAME stdshader_dx9)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "../../devtools/bin/fxc_prep.pl"
    "../../devtools/bin/updateshaders.pl"
    "stdshader_dx9.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "common_fxc.h"
    "common_hlsl_cpp_consts.h"
    "common_ps_fxc.h"
    "common_vs_fxc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Shaders
    "hsv_ps20.fxc"
    "lightmappedgeneric_ps20.fxc"
    "lightmappedgeneric_vs20.fxc"
    "Refract_ps20.fxc"
    "Refract_vs20.fxc"
    "screenspaceeffect_vs20.fxc"
    "shadow_ps20.fxc"
    "shadow_vs20.fxc"
    "ShatteredGlass_ps20.fxc"
    "ShatteredGlass_vs20.fxc"
    "teeth_vs20.fxc"
    "vertexlit_and_unlit_generic_ps20.fxc"
    "vertexlit_and_unlit_generic_vs20.fxc"
    "Water_ps20.fxc"
    "Water_vs20.fxc"
    "WaterCheap_ps20.fxc"
    "WaterCheap_vs20.fxc"
    "WorldVertexTransition_ps20.fxc"
    "WorldVertexTransition_vs20.fxc"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/bumpvects.cpp"
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "BaseVSShader.cpp"
    "BaseVSShader.h"
    "hsv.cpp"
    "lightmappedgeneric.cpp"
    "refract.cpp"
    "shadow.cpp"
    "shatteredglass.cpp"
    "sky.cpp"
    "stdshader_dx9.cpp"
    "teeth.cpp"
    "unlitgeneric.cpp"
    "vertexlitgeneric.cpp"
    "water.cpp"
    "worldvertexalpha.cpp"
    "worldvertextransition.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx9"
        TARGET_NAME_RELEASE  "stdshader_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_dx9"
        TARGET_NAME_RELEASE  "stdshader_dx9"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx9"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx9"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx9"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_dx9"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx9"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_dx9"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_dx9"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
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
            "fopen=dont_use_fopen;"
            "STDSHADER_DX9_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DX9_DLL_EXPORT;"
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
            "fopen=dont_use_fopen;"
            "STDSHADER_DX9_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "STDSHADER_DX9_DLL_EXPORT;"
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
                /DEBUG:FULL;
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
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\stdshader_dx9.dll;..\\..\\..\\bin\\stdshader_dx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" ..\\..\\..\\bin\\stdshader_dx9.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" ..\\..\\..\\bin\\stdshader_dx9.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_dx9.dll;..\\..\\..\\bin\\stdshader_dx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" ..\\..\\..\\bin\\stdshader_dx9.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_dx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_dx9.pdb" ..\\..\\..\\bin\\stdshader_dx9.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    stdshader_dx8
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
endif()



























set(PROJECT_NAME stdshader_hdr_dx9)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "../../devtools/bin/fxc_prep.pl"
    "../../devtools/bin/updateshaders.pl"
    "stdshader_hdr_dx9.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "BaseVSShader.h"
    "common_fxc.h"
    "common_hdr.h"
    "common_hlsl_cpp_consts.h"
    "common_ps_fxc.h"
    "common_vs_fxc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Shaders
    "Bloom_ps20.fxc"
    "BlurFilter_ps20.fxc"
    "BlurFilter_vs20.fxc"
    "Downsample_ps20.fxc"
    "Downsample_vs20.fxc"
    "hsv_ps20.fxc"
    "lightmappedgeneric_hdr_ps20.fxc"
    "lightmappedgeneric_hdr_vs20.fxc"
    "Refract_ps20.fxc"
    "Refract_vs20.fxc"
    "screenspaceeffect_vs20.fxc"
    "shadow_ps20.fxc"
    "shadow_vs20.fxc"
    "ShatteredGlass_ps20.fxc"
    "ShatteredGlass_vs20.fxc"
    "ShowDestAlpha_ps20.fxc"
    "sky_ps20.fxc"
    "sky_vs20.fxc"
    "teeth_vs20.fxc"
    "vertexlit_and_unlit_generic_hdr_ps20.fxc"
    "vertexlit_and_unlit_generic_hdr_vs20.fxc"
    "Water_ps20.fxc"
    "Water_vs20.fxc"
    "WaterCheap_ps20.fxc"
    "WaterCheap_vs20.fxc"
    "WorldVertexAlpha_ps20.fxc"
    "WorldVertexTransition_ps20.fxc"
    "WorldVertexTransition_vs20.fxc"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/bumpvects.cpp"
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "BaseVSShader.cpp"
    "Bloom.cpp"
    "BlurFilterX.cpp"
    "BlurFilterY.cpp"
    "Downsample.cpp"
    "hsv.cpp"
    "lightmappedgeneric_HDR.cpp"
    "refract.cpp"
    "shadow.cpp"
    "shatteredglass.cpp"
    "ShowDestAlpha.cpp"
    "sky.cpp"
    "stdshader_hdr_dx9.cpp"
    "teeth.cpp"
    "unlitgeneric_hdr.cpp"
    "vertexlitgeneric_hdr.cpp"
    "water.cpp"
    "worldvertexalpha.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_hdr_dx9"
        TARGET_NAME_RELEASE  "stdshader_hdr_dx9"
        TARGET_NAME_TEMPLATE "stdshader_hdr_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "stdshader_hdr_dx9"
        TARGET_NAME_RELEASE  "stdshader_hdr_dx9"
        TARGET_NAME_TEMPLATE "stdshader_hdr_dx9"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hdr_dx9"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hdr_dx9"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hdr_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hdr_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hdr_dx9"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_hdr_dx9"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_hdr_dx9"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_hdr_dx9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "stdshader_hdr_dx9"
        ARCHIVE_OUTPUT_NAME_RELEASE  "stdshader_hdr_dx9"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "stdshader_hdr_dx9"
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "HDR;"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "stdshader_hdr_dx9_DLL_EXPORT;"
        "_WIN32;"
        "_CRT_SECURE_NO_WARNINGS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG"
        ">"
        "HDR;"
        "_WINDOWS;"
        "_USRDLL;"
        "fopen=dont_use_fopen;"
        "stdshader_hdr_dx9_DLL_EXPORT;"
        "_WIN32;"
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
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
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            $<$<CONFIG:Template>:
                /O2;
                /Oi;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot
            >
            /W4;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /DEBUG;
                /SAFESEH:NO;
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
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_hdr_dx9.dll;..\\..\\..\\bin\\stdshader_hdr_dx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\stdshader_hdr_dx9.dll;..\\..\\..\\bin\\stdshader_hdr_dx9.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMAND $<CONFIG:Template> if exist ..\\..\\..\\bin\\stdshader_hdr_dx9.dll attrib -r ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND $<CONFIG:Template> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\stdshader_hdr_dx9.dll
        COMMAND $<CONFIG:Template> if exist "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" copy "${OUTPUT_DIRECTORY}stdshader_hdr_dx9.pdb" ..\\..\\..\\bin\\stdshader_hdr_dx9.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    stdshader_dx9
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
    )
endif()



























set(PROJECT_NAME shader_nvfx)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "../../devtools/bin/fxc_prep.pl"
    "../../devtools/bin/updateshaders.pl"
    "shader_nvfx.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "common_fxc.h"
    "common_hlsl_cpp_consts.h"
    "common_ps_fxc.h"
    "common_vs_fxc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Shaders
    "hsv_ps20.fxc"
    "lightmappedgeneric_ps20.fxc"
    "lightmappedgeneric_vs20.fxc"
    "Refract_ps20.fxc"
    "Refract_vs20.fxc"
    "screenspaceeffect_vs20.fxc"
    "shadow_ps20.fxc"
    "shadow_vs20.fxc"
    "ShatteredGlass_ps20.fxc"
    "ShatteredGlass_vs20.fxc"
    "teeth_vs20.fxc"
    "vertexlit_and_unlit_generic_ps20.fxc"
    "vertexlit_and_unlit_generic_vs20.fxc"
    "Water_ps20.fxc"
    "Water_vs20.fxc"
    "WaterCheap_ps20.fxc"
    "WaterCheap_vs20.fxc"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/bumpvects.cpp"
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "BaseVSShader.cpp"
    "BaseVSShader.h"
    "hsv.cpp"
    "lightmappedgeneric.cpp"
    "refract.cpp"
    "shader_nvfx.cpp"
    "shadow.cpp"
    "shatteredglass.cpp"
    "sky.cpp"
    "teeth.cpp"
    "unlitgeneric.cpp"
    "vertexlitgeneric.cpp"
    "water.cpp"
    "worldvertexalpha.cpp"
    "worldvertextransition.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shader_nvfx"
        TARGET_NAME_RELEASE  "shader_nvfx"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shader_nvfx"
        TARGET_NAME_RELEASE  "shader_nvfx"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/debug_nvfx"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./release_nvfx"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/debug_nvfx"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./release_nvfx"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/debug_nvfx"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./release_nvfx"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/debug_nvfx"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./release_nvfx"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shader_nvfx"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shader_nvfx"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shader_nvfx"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shader_nvfx"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x"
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
            "PS20A;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "PS20A;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "PS20A;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "PS20A;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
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
                /DEBUG:FULL;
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
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\shader_nvfx.dll;..\\..\\..\\bin\\shader_nvfx.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shader_nvfx.dll attrib -r ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}shader_nvfx.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx.pdb" ..\\..\\..\\bin\\shader_nvfx.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shader_nvfx.dll attrib -r ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}shader_nvfx.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx.pdb" ..\\..\\..\\bin\\shader_nvfx.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\shader_nvfx.dll;..\\..\\..\\bin\\shader_nvfx.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shader_nvfx.dll attrib -r ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}shader_nvfx.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx.pdb" ..\\..\\..\\bin\\shader_nvfx.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shader_nvfx.dll attrib -r ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}shader_nvfx.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx.pdb" ..\\..\\..\\bin\\shader_nvfx.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shaderlib
    stdshader_dbg
    stdshader_dx6
    stdshader_dx7
    stdshader_dx8
    stdshader_dx9
    stdshader_hdr_dx9
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
endif()



























set(PROJECT_NAME shader_nvfx_ps20)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "../../devtools/bin/fxc_prep.pl"
    "../../devtools/bin/updateshaders.pl"
    "shader_nvfx.txt"
)
source_group("" FILES ${no_group_source_files})

set(Header_Files
    "common_fxc.h"
    "common_hlsl_cpp_consts.h"
    "common_ps_fxc.h"
    "common_vs_fxc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Shaders
    "hsv_ps20.fxc"
    "lightmappedgeneric_ps20.fxc"
    "lightmappedgeneric_vs20.fxc"
    "Refract_ps20.fxc"
    "Refract_vs20.fxc"
    "screenspaceeffect_vs20.fxc"
    "shadow_ps20.fxc"
    "shadow_vs20.fxc"
    "ShatteredGlass_ps20.fxc"
    "ShatteredGlass_vs20.fxc"
    "teeth_vs20.fxc"
    "vertexlit_and_unlit_generic_ps20.fxc"
    "vertexlit_and_unlit_generic_vs20.fxc"
    "Water_ps20.fxc"
    "Water_vs20.fxc"
    "WaterCheap_ps20.fxc"
    "WaterCheap_vs20.fxc"
)
source_group("Shaders" FILES ${Shaders})

set(Source_Files
    "../../public/bumpvects.cpp"
    "../../public/mathlib.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/vmatrix.cpp"
    "BaseVSShader.cpp"
    "BaseVSShader.h"
    "hsv.cpp"
    "lightmappedgeneric.cpp"
    "refract.cpp"
    "shader_nvfx.cpp"
    "shadow.cpp"
    "shatteredglass.cpp"
    "sky.cpp"
    "teeth.cpp"
    "unlitgeneric.cpp"
    "vertexlitgeneric.cpp"
    "water.cpp"
    "worldvertexalpha.cpp"
    "worldvertextransition.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${no_group_source_files}
    ${Header_Files}
    ${Shaders}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Shaders")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shader_nvfx_ps20"
        TARGET_NAME_RELEASE  "shader_nvfx_ps20"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "shader_nvfx_ps20"
        TARGET_NAME_RELEASE  "shader_nvfx_ps20"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Debug_ps20"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Release_ps20"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Debug_ps20"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Release_ps20"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Debug_ps20"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Release_ps20"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Debug_ps20"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./shader_nvfx___Win32_Release_ps20"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shader_nvfx"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shader_nvfx"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "shader_nvfx"
        ARCHIVE_OUTPUT_NAME_RELEASE  "shader_nvfx"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x_ps20"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x_ps20"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x_ps20"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/fxctmp9_nv3x_ps20"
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
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "NV3X;"
            "_WINDOWS;"
            "_USRDLL;"
            "fopen=dont_use_fopen;"
            "shader_nvfx_DLL_EXPORT;"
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
                /DEBUG:FULL;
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
                /DEBUG:FULL;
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
        OUTPUT "..\\..\\..\\bin\\shader_nvfx_ps20.dll;..\\..\\..\\bin\\shader_nvfx_ps20.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shader_nvfx_ps20.dll attrib -r ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" ..\\..\\..\\bin\\shader_nvfx_ps20.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shader_nvfx_ps20.dll attrib -r ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" ..\\..\\..\\bin\\shader_nvfx_ps20.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\shader_nvfx_ps20.dll;..\\..\\..\\bin\\shader_nvfx_ps20.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\shader_nvfx_ps20.dll attrib -r ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" ..\\..\\..\\bin\\shader_nvfx_ps20.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\shader_nvfx_ps20.dll attrib -r ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\shader_nvfx_ps20.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" copy "${OUTPUT_DIRECTORY}shader_nvfx_ps20.pdb" ..\\..\\..\\bin\\shader_nvfx_ps20.pdb
        COMMENT "Publishing to target directory (..\\..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    shader_nvfx
    shaderlib
    stdshader_dbg
    stdshader_dx6
    stdshader_dx7
    stdshader_dx8
    stdshader_dx9
    stdshader_hdr_dx9
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/common/;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../lib/public/"
        ">"
    )
endif()

