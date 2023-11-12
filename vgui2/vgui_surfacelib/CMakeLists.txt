set(PROJECT_NAME vgui_surfacelib)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../common/vgui_surfacelib/FontAmalgam.h"
    "../../common/vgui_surfacelib/FontManager.h"
    "../../common/vgui_surfacelib/Win32Font.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basetypes.h"
    "../../public/dbg/dbg.h"
    "../../public/interface.h"
    "../../public/platform/fasttimer.h"
    "../../public/platform/platform.h"
    "../../public/utlbuffer.h"
    "../../public/utlmemory.h"
    "../../public/utlvector.h"
    "../../public/vector2d.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/utlbuffer.cpp"
    "FontAmalgam.cpp"
    "FontManager.cpp"
    "Win32Font.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} STATIC ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/VGUI")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vgui_surfacelib"
        TARGET_NAME_RELEASE  "vgui_surfacelib"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vgui_surfacelib"
        TARGET_NAME_RELEASE  "vgui_surfacelib"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include"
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
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "_WIN32;"
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "_WIN32;"
            "_LIB;"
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
                /GF;
                /Gy;
                /W4;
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
                /W4;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W4;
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
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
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
        OUTPUT "..\\..\\lib\\public\\vgui_surfacelib.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\lib\\public\\vgui_surfacelib.lib attrib -r ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" copy "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" ..\\..\\lib\\public\\vgui_surfacelib.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\lib\\public\\vgui_surfacelib.lib attrib -r ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" copy "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" ..\\..\\lib\\public\\vgui_surfacelib.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\lib\\public\\vgui_surfacelib.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\lib\\public\\vgui_surfacelib.lib attrib -r ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" copy "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" ..\\..\\lib\\public\\vgui_surfacelib.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\lib\\public\\vgui_surfacelib.lib attrib -r ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\lib\\public\\vgui_surfacelib.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" copy "${OUTPUT_DIRECTORY}vgui_surfacelib.pdb" ..\\..\\lib\\public\\vgui_surfacelib.pdb
    )
endif()

