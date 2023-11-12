set(PROJECT_NAME GameUI)

################################################################################
# Source groups
################################################################################
set(Controls
    "BitmapImagePanel.cpp"
    "BitmapImagePanel.h"
    "CommandCheckButton.cpp"
    "CommandCheckButton.h"
    "CvarNegateCheckButton.cpp"
    "CvarNegateCheckButton.h"
    "CvarSlider.cpp"
    "CvarSlider.h"
    "CvarTextEntry.cpp"
    "CvarTextEntry.h"
    "CvarToggleCheckButton.cpp"
    "CvarToggleCheckButton.h"
    "KeyToggleCheckButton.cpp"
    "KeyToggleCheckButton.h"
    "LabeledCommandComboBox.cpp"
    "LabeledCommandComboBox.h"
    "PanelListPanel.cpp"
    "PanelListPanel.h"
    "vcontrolslistpanel.cpp"
    "vcontrolslistpanel.h"
)
source_group("Controls" FILES ${Controls})

set(Dialogs
    "ContentControlDialog.cpp"
    "ContentControlDialog.h"
    "GameConsoleDialog.cpp"
    "GameConsoleDialog.h"
    "HelpDialog.cpp"
    "HelpDialog.h"
    "LoadGameDialog.cpp"
    "LoadGameDialog.h"
    "MultiplayerAdvancedDialog.cpp"
    "MultiplayerAdvancedDialog.h"
    "NewGameDialog.cpp"
    "NewGameDialog.h"
    "PlayerListDialog.cpp"
    "PlayerListDialog.h"
    "SaveGameDialog.cpp"
    "SaveGameDialog.h"
    "SteamPasswordDialog.cpp"
    "SteamPasswordDialog.h"
)
source_group("Dialogs" FILES ${Dialogs})

set(Header_Files
    "../common/GameUI/IGameUI.h"
    "../common/GameUI/ObjectList.h"
    "../common/GameUI/Random.h"
    "../common/IObjectContainer.h"
    "../common/IRunGameEngine.h"
    "../common/IVguiModule.h"
    "../common/IVGuiModuleLoader.h"
    "../public/BaseUI/IBaseUI.h"
    "../public/BaseUI/IGameConsole.h"
    "../public/cl_dll/IGameClientExports.h"
    "../public/interface.h"
    "../Tracker/common/TrackerMessageFlags.h"
    "../vgui2/src/Memorybitmap.h"
    "BackgroundMenuButton.h"
    "BasePanel.h"
    "ChangeGameDialog.h"
    "CreateMultiplayerGameDialog.h"
    "CreateMultiplayerGameGameplayPage.h"
    "CreateMultiplayerGameServerPage.h"
    "DemoEditDialog.h"
    "DemoEventsDialog.h"
    "DemoPlayerDialog.h"
    "DemoPlayerFileDialog.h"
    "GameConsole.h"
    "GameUI_Interface.h"
    "LoadingDialog.h"
    "ModInfo.h"
    "ScriptObject.h"
    "Sys_Utils.h"
    "Taskbar.h"
    "taskframe.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Options_Dialog
    "OptionsDialog.cpp"
    "OptionsDialog.h"
    "OptionsSubAdvanced.cpp"
    "OptionsSubAdvanced.h"
    "OptionsSubAudio.cpp"
    "OptionsSubAudio.h"
    "OptionsSubKeyboard.cpp"
    "OptionsSubKeyboard.h"
    "OptionsSubMouse.cpp"
    "OptionsSubMouse.h"
    "OptionsSubMultiplayer.cpp"
    "OptionsSubMultiplayer.h"
    "OptionsSubVideo.cpp"
    "OptionsSubVideo.h"
    "OptionsSubVoice.cpp"
    "OptionsSubVoice.h"
)
source_group("Options Dialog" FILES ${Options_Dialog})

set(Source_Files
    "../common/GameUI/ObjectList.cpp"
    "../common/GameUI/Random.cpp"
    "../public/checksum_md5.cpp"
    "../public/convar.cpp"
    "../public/interface.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlsymbol.cpp"
    "../Tracker/common/msgbuffer.cpp"
    "../Tracker/common/netapi.cpp"
    "../Tracker/common/Socket.cpp"
    "BackgroundMenuButton.cpp"
    "BasePanel.cpp"
    "ChangeGameDialog.cpp"
    "CreateMultiplayerGameBotPage.cpp"
    "CreateMultiplayerGameDialog.cpp"
    "CreateMultiplayerGameGameplayPage.cpp"
    "CreateMultiplayerGameServerPage.cpp"
    "GameConsole.cpp"
    "GameUI_Interface.cpp"
    "LoadingDialog.cpp"
    "LogoFile.cpp"
    "ModInfo.cpp"
    "RunGameEngine.cpp"
    "ScriptObject.cpp"
    "Sys_Utils.cpp"
    "Taskbar.cpp"
    "TaskButton.cpp"
    "TaskButton.h"
    "VGuiSystemModuleLoader.cpp"
    "VGuiSystemModuleLoader.h"
)
source_group("Source Files" FILES ${Source_Files})

set(ALL_FILES
    ${Controls}
    ${Dialogs}
    ${Header_Files}
    ${Options_Dialog}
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
        TARGET_NAME_DEBUG    "GameUI"
        TARGET_NAME_RELEASE  "GameUI"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "GameUI"
        TARGET_NAME_RELEASE  "GameUI"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "GameUI"
        ARCHIVE_OUTPUT_NAME_RELEASE  "GameUI"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "GameUI"
        ARCHIVE_OUTPUT_NAME_RELEASE  "GameUI"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hltv/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Tracker/common"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hltv/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Tracker/common"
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
            "_WINDOWS;"
            "_USRDLL;"
            "GAMEUI_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "GAMEUI_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "GAMEUI_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "GAMEUI_EXPORTS;"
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
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG:FULL;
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
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG:FULL;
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
        OUTPUT "$(ProjectDir)..\\..\\tf2\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\tf2\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\hl2\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\hl2\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\hl1\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\hl1\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\cstrike\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\cstrike\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "$(ProjectDir)..\\..\\tf2\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\tf2\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\hl2\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\hl2\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\hl1\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\hl1\\bin\\$(TargetName).pdb;$(ProjectDir)..\\..\\cstrike\\bin\\$(TargetName).dll;$(ProjectDir)..\\..\\cstrike\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\${TARGET_NAME}.pdb"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\"
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\tf2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl2\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\hl1\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll" attrib -r "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if not exist "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\" mkdir "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\"
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\cstrike\\bin\\${TARGET_NAME}.dll"
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\${TARGET_NAME}.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    ServerBrowser
    tier0
    vgui_controls
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32;"
            "Ws2_32"
        ">"
        "$<$<CONFIG:Release>:"
            "Shlwapi;"
            "odbc32;"
            "odbccp32;"
            "wsock32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "odbc32;"
            "odbccp32;"
            "Ws2_32"
        ">"
        "$<$<CONFIG:Release>:"
            "Shlwapi;"
            "odbc32;"
            "odbccp32;"
            "wsock32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

