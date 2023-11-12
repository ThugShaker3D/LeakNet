set(PROJECT_NAME vgui2)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../common/SteamBootStrapper.h"
    "../../common/vgui/HtmlWindow.h"
    "../../common/vgui_surfacelib/FontAmalgam.h"
    "../../common/vgui_surfacelib/FontManager.h"
    "../../common/vgui_surfacelib/Win32Font.h"
    "../../public/basetypes.h"
    "../../public/Color.h"
    "../../public/tier0/dbg.h"
    "../../public/filesystem.h"
    #"../../public/IKeyValues.h" # VXP: IKeyValuesSystem?
    "../../public/interface.h"
    "../../public/tier0/fasttimer.h"
    "../../public/tier0/platform.h"
    "../../public/utlbuffer.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlpriorityqueue.h"
    "../../public/utlrbtree.h"
    "../../public/utlvector.h"
    "../../public/vector2d.h"
    "../../public/KeyValues.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "bitmap.h"
    "fileimage.h"
    "../../public/vgui/IInputInternal.h"
    "IMessageListener.h"
    "vgui_internal.h"
    "VPanel.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Interfaces
    "../../public/appframework/IAppSystem.h"
    "../../public/vgui/IBorder.h"
    "../../public/vgui/IClientPanel.h"
    "../../public/vgui/IHTML.h"
    "../../public/vgui/IImage.h"
    "../../public/vgui/IInput.h"
    "../../public/vgui/ILocalize.h"
    "../../public/vgui/IPanel.h"
    "../../public/vgui/IScheme.h"
    "../../public/vgui/ISurface.h"
    "../../public/vgui/ISystem.h"
    "../../public/vgui/IVGui.h"
    "VGUI_Border.h"
)
source_group("Interfaces" FILES ${Interfaces})

set(Source_Files
    "../../public/characterset.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/interface.cpp"
    "../../public/keyvalues.cpp"
    "../../public/tier0/memoverride.cpp"
    "../../public/utlbuffer.cpp"
    "../../public/utlsymbol.cpp"
    "Bitmap.cpp"
    "Border.cpp"
    "fileimage.cpp"
    "htmlwindow.cpp"
    "InputWin32.cpp"
    "LocalizedStringTable.cpp"
    "MemoryBitmap.cpp"
    "Memorybitmap.h"
    "MessageListener.cpp"
    "Scheme.cpp"
    "Surface.cpp"
    "System.cpp"
    "vgui.cpp"
    "vgui_internal.cpp"
    "vgui_key_translation.cpp"
    "VPanel.cpp"
    "VPanelWrapper.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Interfaces}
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
        TARGET_NAME_DEBUG    "vgui2"
        TARGET_NAME_RELEASE  "vgui2"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vgui2"
        TARGET_NAME_RELEASE  "vgui2"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "vgui2"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vgui2"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "vgui2"
        ARCHIVE_OUTPUT_NAME_RELEASE  "vgui2"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/."
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/."
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/."
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/."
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
            "WIN32;"
            "_WINDOWS;"
            "_USRDLL;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "WIN32;"
            "_WINDOWS;"
            "_USRDLL;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "WIN32;"
            "_WINDOWS;"
            "_USRDLL;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "WIN32;"
            "_WINDOWS;"
            "_USRDLL;"
            "DONT_PROTECT_FILEIO_FUNCTIONS;"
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
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /GR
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
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /GR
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
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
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
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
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
        OUTPUT "..\\..\\..\\bin\\vgui2.dll;..\\..\\..\\bin\\vgui2.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\vgui2.dll attrib -r ..\\..\\..\\bin\\vgui2.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\vgui2.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vgui2.pdb" copy "${OUTPUT_DIRECTORY}vgui2.pdb" ..\\..\\..\\bin\\vgui2.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\vgui2.dll attrib -r ..\\..\\..\\bin\\vgui2.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\vgui2.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vgui2.pdb" copy "${OUTPUT_DIRECTORY}vgui2.pdb" ..\\..\\..\\bin\\vgui2.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\vgui2.dll;..\\..\\..\\bin\\vgui2.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\bin\\vgui2.dll attrib -r ..\\..\\..\\bin\\vgui2.dll
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\vgui2.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vgui2.pdb" copy "${OUTPUT_DIRECTORY}vgui2.pdb" ..\\..\\..\\bin\\vgui2.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\bin\\vgui2.dll attrib -r ..\\..\\..\\bin\\vgui2.dll
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin\\vgui2.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vgui2.pdb" copy "${OUTPUT_DIRECTORY}vgui2.pdb" ..\\..\\..\\bin\\vgui2.pdb
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vgui_surfacelib
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "odbc32;"
            "odbccp32;"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

