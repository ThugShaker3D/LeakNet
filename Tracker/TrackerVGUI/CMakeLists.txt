set(PROJECT_NAME trackervgui)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../../common/info_key.h"
    "../public/ITrackerUser.h"
    "../../common/GameUI/Random.h"
    "../../public/interface.h"
    "../common/TrackerProtocol.h"
    "../TrackerUI/Buddy.h"
    "../TrackerUI/BuddyButton.h"
    "../TrackerUI/BuddySectionHeader.h"
    "../TrackerUI/DialogAbout.h"
    "../TrackerUI/DialogAuthRequest.h"
    "../TrackerUI/DialogChat.h"
    "../TrackerUI/DialogFindBuddy.h"
    "../TrackerUI/DialogLoginUser.h"
    "../TrackerUI/DialogOptions.h"
    "../TrackerUI/DialogRemoveUser.h"
    "../TrackerUI/DialogUserInfo.h"
    "../TrackerUI/OnlineStatus.h"
    "../TrackerUI/OnlineStatusSelectComboBox.h"
    "../TrackerUI/PanelValveLogo.h"
    "../TrackerUI/ServerSession.h"
    "../TrackerUI/SubPanelBuddyList.h"
    "../TrackerUI/SubPanelConnectionIntro.h"
    "../TrackerUI/SubPanelConnectionTest.h"
    "../TrackerUI/SubPanelCreateUser.h"
    "../TrackerUI/SubPanelCreateUser2.h"
    "../TrackerUI/SubPanelCreateUser3.h"
    "../TrackerUI/SubPanelError.h"
    "../TrackerUI/SubPanelFindBuddy.h"
    "../TrackerUI/SubPanelFindBuddyComplete.h"
    "../TrackerUI/SubPanelFindBuddyRequestAuth.h"
    "../TrackerUI/SubPanelFindBuddyResults.h"
    "../TrackerUI/SubPanelLoginUser.h"
    "../TrackerUI/SubPanelLoginUser2.h"
    "../TrackerUI/SubPanelOptionsChat.h"
    "../TrackerUI/SubPanelOptionsConnection.h"
    "../TrackerUI/SubPanelOptionsPersonal.h"
    "../TrackerUI/SubPanelOptionsSounds.h"
    "../TrackerUI/SubPanelSelectLoginOption.h"
    "../TrackerUI/SubPanelUserInfoDetails.h"
    "../TrackerUI/SubPanelUserInfoStatus.h"
    #"../TrackerUI/SystemBuddyButton.h"
    "../TrackerUI/Tracker.h"
    "../TrackerUI/TrackerDialog.h"
    "../TrackerUI/TrackerDoc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../../common/GameUI/Random.cpp"
    "../../common/info_key.cpp"
    "../../public/interface.cpp"
    "../../vgui2/controls/LabeledSlider.cpp"
    "../common/IceKey.cpp"
    "../TrackerUI/Buddy.cpp"
    "../TrackerUI/BuddyButton.cpp"
    "../TrackerUI/BuddySectionHeader.cpp"
    "../TrackerUI/BuildNum.cpp"
    "../TrackerUI/DialogAbout.cpp"
    "../TrackerUI/DialogAuthRequest.cpp"
    "../TrackerUI/DialogChat.cpp"
    "../TrackerUI/DialogFindBuddy.cpp"
    "../TrackerUI/DialogLoginUser.cpp"
    "../TrackerUI/DialogOptions.cpp"
    "../TrackerUI/DialogRemoveUser.cpp"
    "../TrackerUI/DialogUserInfo.cpp"
    "../TrackerUI/OnlineStatus.cpp"
    "../TrackerUI/OnlineStatusSelectComboBox.cpp"
    "../TrackerUI/PanelValveLogo.cpp"
    "../TrackerUI/ServerSession.cpp"
    "../TrackerUI/SubPanelBuddyList.cpp"
    "../TrackerUI/SubPanelConnectionIntro.cpp"
    "../TrackerUI/SubPanelConnectionTest.cpp"
    "../TrackerUI/SubPanelCreateUser.cpp"
    "../TrackerUI/SubPanelCreateUser2.cpp"
    "../TrackerUI/SubPanelCreateUser3.cpp"
    "../TrackerUI/SubPanelError.cpp"
    "../TrackerUI/SubPanelFindBuddy.cpp"
    "../TrackerUI/SubPanelFindBuddyComplete.cpp"
    "../TrackerUI/SubPanelFindBuddyRequestAuth.cpp"
    "../TrackerUI/SubPanelFindBuddyResults.cpp"
    "../TrackerUI/SubPanelLoginUser.cpp"
    "../TrackerUI/SubPanelLoginUser2.cpp"
    "../TrackerUI/SubPanelOptionsChat.cpp"
    "../TrackerUI/SubPanelOptionsConnection.cpp"
    "../TrackerUI/SubPanelOptionsPersonal.cpp"
    "../TrackerUI/SubPanelOptionsSounds.cpp"
    "../TrackerUI/SubPanelSelectLoginOption.cpp"
    "../TrackerUI/SubPanelTrackerState.cpp"
    "../TrackerUI/SubPanelUserInfoDetails.cpp"
    "../TrackerUI/SubPanelUserInfoStatus.cpp"
    "../TrackerUI/Tracker.cpp"
    "../TrackerUI/TrackerDialog.cpp"
    "../TrackerUI/TrackerDoc.cpp"
    "../TrackerUI/TrackerRunGameEngine.cpp"
    "../TrackerUI/TrackerUIVGuiModule.cpp"
    "../TrackerUI/TrackerUser.cpp"
    "testfile.cpp"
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

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "trackervgui"
        TARGET_NAME_RELEASE  "trackervgui"
        TARGET_NAME_TEMPLATE "trackervgui"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "trackervgui"
        TARGET_NAME_RELEASE  "trackervgui"
        TARGET_NAME_TEMPLATE "trackervgui"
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
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../TrackerUI"
        ">"
        "$<$<CONFIG:Template>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../TrackerUI"
        ">"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/vlocalize;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../TrackerUI"
        ">"
        "$<$<CONFIG:Template>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../TrackerUI"
        ">"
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
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Bin\\trackervgui.exe attrib -r ..\\..\\..\\Platform\\Bin\\trackervgui.exe
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Bin\\trackervgui.exe
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName)$(TargetExt);..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Bin\\trackervgui.exe attrib -r ..\\..\\..\\Platform\\Bin\\trackervgui.exe
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Bin\\trackervgui.exe
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\bin\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND $<CONFIG:Template> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    FileSystem_Stdio
    TrackerNET
    tier0
    vgui2
    vgui_controls
    vgui_surfacelib
    vguimatsurface
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "wsock32"
        ">"
        "$<$<CONFIG:Template>:"
            "wsock32"
        ">"
        "odbc32;"
        "odbccp32"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "wsock32"
        ">"
        "$<$<CONFIG:Template>:"
            "wsock32"
        ">"
        "odbc32;"
        "odbccp32"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

