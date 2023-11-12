set(PROJECT_NAME TrackerUI)

################################################################################
# Source groups
################################################################################
set(Dialogs
    "DialogAuthRequest.cpp"
    "DialogAuthRequest.h"
    "DialogChat.cpp"
    "DialogChat.h"
    "DialogRemoveUser.cpp"
    "DialogRemoveUser.h"
)
source_group("Dialogs" FILES ${Dialogs})

set(Find_Buddy_Wizard
    "DialogFindBuddy.cpp"
    "DialogFindBuddy.h"
    "SubPanelFindBuddy.cpp"
    "SubPanelFindBuddy.h"
    "SubPanelFindBuddyComplete.cpp"
    "SubPanelFindBuddyComplete.h"
    "SubPanelFindBuddyRequestAuth.cpp"
    "SubPanelFindBuddyRequestAuth.h"
    "SubPanelFindBuddyResults.cpp"
    "SubPanelFindBuddyResults.h"
)
source_group("Find Buddy Wizard" FILES ${Find_Buddy_Wizard})

set(Header_Files
    "../../common/info_key.h"
    "../public/ITrackerUser.h"
    "../../common/GameUI/Random.h"
    "../../public/interface.h"
    "../common/TrackerProtocol.h"
    "Buddy.h"
    "BuddyButton.h"
    "BuddySectionHeader.h"
    "DialogAbout.h"
    "OnlineStatus.h"
    "OnlineStatusSelectComboBox.h"
    "PanelValveLogo.h"
    "ServerSession.h"
    "SubPanelBuddyList.h"
    #"SystemBuddyButton.h"
    "Tracker.h"
    "TrackerDialog.h"
    "TrackerDoc.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Login_Wizard
    "DialogLoginUser.cpp"
    "DialogLoginUser.h"
    "SubPanelConnectionIntro.cpp"
    "SubPanelConnectionIntro.h"
    "SubPanelConnectionTest.cpp"
    "SubPanelConnectionTest.h"
    "SubPanelCreateUser.cpp"
    "SubPanelCreateUser.h"
    "SubPanelCreateUser2.cpp"
    "SubPanelCreateUser2.h"
    "SubPanelCreateUser3.cpp"
    "SubPanelCreateUser3.h"
    "SubPanelError.cpp"
    "SubPanelError.h"
    "SubPanelLoginUser.cpp"
    "SubPanelLoginUser.h"
    "SubPanelLoginUser2.cpp"
    "SubPanelLoginUser2.h"
    "SubPanelSelectLoginOption.cpp"
    "SubPanelSelectLoginOption.h"
)
source_group("Login Wizard" FILES ${Login_Wizard})

set(Options_Dialog
    "DialogOptions.cpp"
    "DialogOptions.h"
    "SubPanelOptionsChat.cpp"
    "SubPanelOptionsChat.h"
    "SubPanelOptionsConnection.cpp"
    "SubPanelOptionsConnection.h"
    "SubPanelOptionsPersonal.cpp"
    "SubPanelOptionsPersonal.h"
    "SubPanelOptionsSounds.cpp"
    "SubPanelOptionsSounds.h"
)
source_group("Options Dialog" FILES ${Options_Dialog})

set(Source_Files
    "../../common/GameUI/Random.cpp"
    "../../common/info_key.cpp"
    "../../public/interface.cpp"
    "../common/IceKey.cpp"
    "Buddy.cpp"
    "BuddyButton.cpp"
    "BuddySectionHeader.cpp"
    "BuildNum.cpp"
    "DialogAbout.cpp"
    "OnlineStatus.cpp"
    "OnlineStatusSelectComboBox.cpp"
    "PanelValveLogo.cpp"
    "ServerSession.cpp"
    "SubPanelBuddyList.cpp"
    "SubPanelTrackerState.cpp"
    "Tracker.cpp"
    "TrackerDialog.cpp"
    "TrackerDoc.cpp"
    "TrackerRunGameEngine.cpp"
    "TrackerUIVGuiModule.cpp"
    "TrackerUser.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(UserInfo_Dialog
    "DialogUserInfo.cpp"
    "DialogUserInfo.h"
    "SubPanelUserInfoDetails.cpp"
    "SubPanelUserInfoDetails.h"
    "SubPanelUserInfoStatus.cpp"
    "SubPanelUserInfoStatus.h"
)
source_group("UserInfo Dialog" FILES ${UserInfo_Dialog})

set(ALL_FILES
    ${Dialogs}
    ${Find_Buddy_Wizard}
    ${Header_Files}
    ${Login_Wizard}
    ${Options_Dialog}
    ${Source_Files}
    ${UserInfo_Dialog}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Side Projects/Tracker")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "TrackerUI"
        TARGET_NAME_RELEASE  "TrackerUI"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "TrackerUI"
        TARGET_NAME_RELEASE  "TrackerUI"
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
        ARCHIVE_OUTPUT_NAME_DEBUG    "TrackerUI"
        ARCHIVE_OUTPUT_NAME_RELEASE  "TrackerUI"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "TrackerUI"
        ARCHIVE_OUTPUT_NAME_RELEASE  "TrackerUI"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../Public"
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
            "TRACKERUI_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "TRACKERUI_EXPORTS;"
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
            "TRACKERUI_EXPORTS;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_USRDLL;"
            "TRACKERUI_EXPORTS;"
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
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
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
                /SUBSYSTEM:CONSOLE;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NOLOGO;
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
        OUTPUT "..\\..\\..\\Platform\\Friends\\TrackerUI.dll;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\Platform\\Friends\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\Platform\\Friends\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Friends\\TrackerUI.dll attrib -r ..\\..\\..\\Platform\\Friends\\TrackerUI.dll
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Friends\\TrackerUI.dll
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\Platform\\Friends\\TrackerUI.dll;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" "$<SHELL_PATH:${CMAKE_CURRENT_SOURCE_DIR}/>..\\..\\..\\Platform\\Friends\\${TARGET_NAME}$ENV{TargetExt}"
        COMMAND    $<CONFIG:Debug> call ..\\..\\filecopy.bat "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\Platform\\Friends\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\Platform\\Friends\\TrackerUI.dll attrib -r ..\\..\\..\\Platform\\Friends\\TrackerUI.dll
        COMMAND  $<CONFIG:Release> if exist $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> copy $<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>> ..\\..\\..\\Platform\\Friends\\TrackerUI.dll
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
            "wsock32"
        ">"
        "$<$<CONFIG:Release>:"
            "kernel32;"
            "user32;"
            "gdi32;"
            "winspool;"
            "comdlg32;"
            "advapi32;"
            "shell32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "wsock32"
        ">"
        "$<$<CONFIG:Release>:"
            "kernel32;"
            "user32;"
            "gdi32;"
            "winspool;"
            "comdlg32;"
            "advapi32;"
            "shell32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

