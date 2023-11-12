set(PROJECT_NAME vgui_controls)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.h"
    "../../public/interface.h"
    "../../public/keyvalues.h"
    "../../public/mempool.h"
    "../../public/tier0/memdbgoff.h"
    "../../public/tier0/memdbgon.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlvector.h"
    "../../public/vgui_controls/AnimatingImagePanel.h"
    "../../public/vgui_controls/AnimationController.h"
    "../../public/vgui_controls/BuildGroup.h"
    "../../public/vgui_controls/BuildModeDialog.h"
    "../../public/vgui_controls/Button.h"
    "../../public/vgui_controls/CheckButton.h"
    "../../public/vgui_controls/ComboBox.h"
    "../../public/vgui_controls/Controls.h"
    "../../public/vgui_controls/DialogManager.h"
    "../../public/vgui_controls/Divider.h"
    "../../public/vgui_controls/EditablePanel.h"
    "../../public/vgui_controls/FileOpenDialog.h"
    "../../public/vgui_controls/FocusNavGroup.h"
    "../../public/vgui_controls/Frame.h"
    "../../public/vgui_controls/GraphPanel.h"
    "../../public/vgui_controls/HTML.h"
    "../../public/vgui_controls/Image.h"
    "../../public/vgui_controls/ImageList.h"
    "../../public/vgui_controls/ImagePanel.h"
    "../../public/vgui_controls/Label.h"
    "../../public/vgui_controls/LabelComboBox.h"
    "../../public/vgui_controls/LabeledSlider.h"
    "../../public/vgui_controls/ListPanel.h"
    "../../public/vgui_controls/ListViewPanel.h"
    "../../public/vgui_controls/Menu.h"
    "../../public/vgui_controls/MenuBar.h"
    "../../public/vgui_controls/MenuButton.h"
    "../../public/vgui_controls/MenuItem.h"
    "../../public/vgui_controls/MessageBox.h"
    "../../public/vgui_controls/Panel.h"
    "../../public/vgui_controls/PanelAnimationVar.h"
    "../../public/vgui_controls/PanelListPanel.h"
    "../../public/vgui_controls/PHandle.h"
    "../../public/vgui_controls/ProgressBar.h"
    "../../public/vgui_controls/ProgressBox.h"
    "../../public/vgui_controls/PropertyDialog.h"
    "../../public/vgui_controls/PropertyPage.h"
    "../../public/vgui_controls/PropertySheet.h"
    "../../public/vgui_controls/QueryBox.h"
    "../../public/vgui_controls/RadioButton.h"
    "../../public/vgui_controls/RichText.h"
    "../../public/vgui_controls/ScrollBar.h"
    "../../public/vgui_controls/ScrollBarSlider.h"
    "../../public/vgui_controls/SectionedListPanel.h"
    "../../public/vgui_controls/Slider.h"
    "../../public/vgui_controls/TextEntry.h"
    "../../public/vgui_controls/TextImage.h"
    "../../public/vgui_controls/ToggleButton.h"
    "../../public/vgui_controls/Tooltip.h"
    "../../public/vgui_controls/TreeView.h"
    "../../public/vgui_controls/URLLabel.h"
    "../../public/vgui_controls/WizardPanel.h"
    "../../public/vgui_controls/WizardSubPanel.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../public/characterset.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/keyvalues.cpp"
    "../../public/mempool.cpp"
    "../../public/utlsymbol.cpp"
    "AnimatingImagePanel.cpp"
    "AnimationController.cpp"
    "BuildGroup.cpp"
    "BuildModeDialog.cpp"
    "Button.cpp"
    "CheckButton.cpp"
    "ComboBox.cpp"
    "controls.cpp"
    "Divider.cpp"
    "EditablePanel.cpp"
    "FileOpenDialog.cpp"
    "FocusNavGroup.cpp"
    "Frame.cpp"
    "GraphPanel.cpp"
    "HTML.cpp"
    "Image.cpp"
    "ImageList.cpp"
    "ImagePanel.cpp"
    "Label.cpp"
    "LabelComboBox.cpp"
    "ListPanel.cpp"
    "ListViewPanel.cpp"
    "Menu.cpp"
    "MenuBar.cpp"
    "MenuButton.cpp"
    "MenuItem.cpp"
    "MessageBox.cpp"
    "Panel.cpp"
    "PanelListPanel.cpp"
    "ProgressBar.cpp"
    "ProgressBox.cpp"
    "PropertyDialog.cpp"
    "PropertyPage.cpp"
    "PropertySheet.cpp"
    "QueryBox.cpp"
    "RadioButton.cpp"
    "RichText.cpp"
    "ScrollBar.cpp"
    "ScrollBarSlider.cpp"
    "SectionedListPanel.cpp"
    "Slider.cpp"
    "TextEntry.cpp"
    "TextImage.cpp"
    "ToggleButton.cpp"
    "Tooltip.cpp"
    "TreeView.cpp"
    "URLLabel.cpp"
    "WizardPanel.cpp"
    "WizardSubPanel.cpp"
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
        TARGET_NAME_DEBUG    "vgui_controls"
        TARGET_NAME_RELEASE  "vgui_controls"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "vgui_controls"
        TARGET_NAME_RELEASE  "vgui_controls"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common"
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
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "_DEBUG;"
            "_LIB;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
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
                /W4;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W4;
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
        OUTPUT "$(ProjectDir)..\\..\\lib\\public\\$(TargetName).lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.lib"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.lib"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "$(ProjectDir)..\\..\\lib\\public\\$(TargetName).lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.lib"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.lib"
        COMMAND  $<CONFIG:Release> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\lib\\public\\${TARGET_NAME}.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
)

