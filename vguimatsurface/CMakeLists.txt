set(PROJECT_NAME vguimatsurface)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/vgui/HtmlWindow.h"
    "../common/vgui_surfacelib/FontAmalgam.h"
    "../common/vgui_surfacelib/FontManager.h"
    "../common/vgui_surfacelib/Win32Font.h"
    "../public/appframework/IAppSystem.h"
    "../public/basetypes.h"
    "../public/characterset.h"
    "../public/checksum_crc.h"
    "../public/commonmacros.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/icreatevfont.h"
    "../public/imageloader.h"
    "../public/interface.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/pixelwriter.h"
    "../public/utllinkedlist.h"
    "../public/utlmemory.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "Clip2D.h"
    "Cursor.h"
    "Input.h"
    "TextureDictionary.h"
    "vguimatsurface.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/vmatrix.cpp"
    "../vgui2/src/htmlwindow.cpp"
    "../vgui2/src/MemoryBitmap.cpp"
    "../vgui2/src/vgui_key_translation.cpp"
    "../vgui2/src/vgui_key_translation.h"
    "Clip2D.cpp"
    "Cursor.cpp"
    "FontTextureCache.cpp"
    "FontTextureCache.h"
    "Input.cpp"
    "MatSystemSurface.cpp"
    "MatSystemSurface.h"
    "TextureDictionary.cpp"
    "vguimatsurfacestats.cpp"
    "vguimatsurfacestats.h"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/VGUI")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vguimatsurface"
        TARGET_NAME_RELEASE  "vguimatsurface"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vguimatsurface"
        TARGET_NAME_RELEASE  "vguimatsurface"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "vguimatsurface"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vguimatsurface"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vguimatsurface"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vguimatsurface"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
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
            "BENCHMARK;"
            "_USRDLL;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "VGUIMATSURFACE_DLL_EXPORT;"
            "_WIN32;"
            "GAMEUI_EXPORTS;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "ENABLE_HTMLWINDOW;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "BENCHMARK;"
            "_USRDLL;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "VGUIMATSURFACE_DLL_EXPORT;"
            "_WIN32;"
            "GAMEUI_EXPORTS;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "ENABLE_HTMLWINDOW;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "BENCHMARK;"
            "_USRDLL;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "VGUIMATSURFACE_DLL_EXPORT;"
            "_WIN32;"
            "GAMEUI_EXPORTS;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "ENABLE_HTMLWINDOW;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "BENCHMARK;"
            "_USRDLL;"
            "_WINDOWS;"
            "fopen=dont_use_fopen;"
            "VGUIMATSURFACE_DLL_EXPORT;"
            "_WIN32;"
            "GAMEUI_EXPORTS;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "ENABLE_HTMLWINDOW;"
            "PROTECTED_THINGS_ENABLE;"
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
                /ZI;
                /GR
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
                /ZI;
                /GR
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
                /NODEFAULTLIB:LIBCMT;
                /NODEFAULTLIB:libcd;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd;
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
                /NODEFAULTLIB:LIBCMT;
                /NODEFAULTLIB:libcd;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc;
                /NODEFAULTLIB:libcd;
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
        OUTPUT "..\\..\\bin\\vguimatsurface.dll;..\\..\\bin\\vguimatsurface.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vguimatsurface.dll attrib -r ..\\..\\bin\\vguimatsurface.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vguimatsurface.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vguimatsurface.pdb" copy "${OUTPUT_DIRECTORY}vguimatsurface.pdb" ..\\..\\bin\\vguimatsurface.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vguimatsurface.dll attrib -r ..\\..\\bin\\vguimatsurface.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vguimatsurface.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vguimatsurface.pdb" copy "${OUTPUT_DIRECTORY}vguimatsurface.pdb" ..\\..\\bin\\vguimatsurface.pdb
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\vguimatsurface.dll;..\\..\\bin\\vguimatsurface.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\vguimatsurface.dll attrib -r ..\\..\\bin\\vguimatsurface.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vguimatsurface.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vguimatsurface.pdb" copy "${OUTPUT_DIRECTORY}vguimatsurface.pdb" ..\\..\\bin\\vguimatsurface.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\vguimatsurface.dll attrib -r ..\\..\\bin\\vguimatsurface.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\vguimatsurface.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vguimatsurface.pdb" copy "${OUTPUT_DIRECTORY}vguimatsurface.pdb" ..\\..\\bin\\vguimatsurface.pdb
        COMMENT "Publishing to target directory (..\\..\\bin\\)..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vgui_controls
    vgui_surfacelib
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "vgui_surfacelib"
        ">"
        "$<$<CONFIG:Release>:"
            "vgui_surfacelib"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "vgui_surfacelib"
        ">"
        "$<$<CONFIG:Release>:"
            "vgui_surfacelib"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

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

