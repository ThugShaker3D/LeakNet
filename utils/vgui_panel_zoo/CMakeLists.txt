set(PROJECT_NAME panel_zoo)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../public/interface.h"
    "CControlCatalog.h"
    "DemoPage.h"
    "MenuDemo.h"
    "SampleListPanelBoth.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/interface.cpp"
    "../../vgui2/controls/LabeledSlider.cpp"
    "AnimatingImagePanelDemo.cpp"
    "ButtonDemo.cpp"
    "ButtonDemo2.cpp"
    "CascadingMenu.cpp"
    "CControlCatalog.cpp"
    "CheckButtonDemo.cpp"
    "ComboBox2.cpp"
    "ComboBoxDemo.cpp"
    "DefaultColors.cpp"
    "DemoPage.cpp"
    "EditablePanel2Demo.cpp"
    "EditablePanelDemo.cpp"
    "FileOpenDialogDemo.cpp"
    "FrameDemo.cpp"
    "HTMLDemo.cpp"
    "HTMLDemo2.cpp"
    "ImageDemo.cpp"
    "ImagePanelDemo.cpp"
    "Label2Demo.cpp"
    "LabelDemo.cpp"
    "ListPanelDemo.cpp"
    "MenuBarDemo.cpp"
    "MenuDemo.cpp"
    "MenuDemo2.cpp"
    "MessageBoxDemo.cpp"
    "ProgressBarDemo.cpp"
    "QueryBoxDemo.cpp"
    "RadioButtonDemo.cpp"
    "SampleButtons.cpp"
    "SampleCheckButtons.cpp"
    "SampleDropDowns.cpp"
    "SampleEditFields.cpp"
    "SampleListCategories.cpp"
    "SampleListPanelBoth.cpp"
    "SampleListPanelColumns.cpp"
    "SampleMenus.cpp"
    "SampleRadioButtons.cpp"
    "SampleSliders.cpp"
    "SampleTabs.cpp"
    "ScrollBar2Demo.cpp"
    "ScrollBarDemo.cpp"
    "testfile.cpp"
    "TextEntryDemo.cpp"
    "TextEntryDemo2.cpp"
    "TextEntryDemo3.cpp"
    "TextEntryDemo4.cpp"
    "TextEntryDemo5.cpp"
    "TextImageDemo.cpp"
    "ToggleButtonDemo.cpp"
    "TooltipDemo.cpp"
    "WizardPanelDemo.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Side Projects")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "panel_zoo"
        TARGET_NAME_RELEASE  "panel_zoo"
        TARGET_NAME_TEMPLATE "panel_zoo"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "panel_zoo"
        TARGET_NAME_RELEASE  "panel_zoo"
        TARGET_NAME_TEMPLATE "panel_zoo"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Debug"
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
            MultiThreadedDebug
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
            MultiThreadedDebug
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
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/vlocalize;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/vlocalize;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "_DEBUG;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "WIN32;"
        "_WINDOWS;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG"
        ">"
        "$<$<CONFIG:Template>:"
            "_DEBUG;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "WIN32;"
        "_WINDOWS;"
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
                /Gm;
                /Od;
                /RTC1;
                /ZI
            >
            /W4;
            /GR;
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
                /Gm;
                /Od;
                /RTC1;
                /ZI
            >
            /W4;
            /GR;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:libcd.lib;
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc.lib;
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcd.lib;
                /DEBUG;
                /INCREMENTAL
            >
            /NOLOGO;
            /SUBSYSTEM:WINDOWS
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:libcd.lib;
                /DEBUG;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libc.lib;
                /DEBUG:FULL;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcd.lib;
                /DEBUG;
                /INCREMENTAL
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
        OUTPUT "..\\..\\..\\bin\\$(TargetName)$(TargetExt);..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Bin\\panel_zoo.exe attrib -r ..\\..\\..\\Platform\\Bin\\panel_zoo.exe
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Bin\\panel_zoo.exe
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName)$(TargetExt);..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Bin\\panel_zoo.exe attrib -r ..\\..\\..\\Platform\\Bin\\panel_zoo.exe
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Bin\\panel_zoo.exe
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "odbc32;"
        "odbccp32"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "odbc32;"
        "odbccp32"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

