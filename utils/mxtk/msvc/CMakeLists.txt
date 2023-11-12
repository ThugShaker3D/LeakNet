set(PROJECT_NAME mxtoolkitwin32)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../include/mx/gl.h"
    "../include/mx/mx.h"
    "../include/mx/mxbmp.h"
    "../include/mx/mxbutton.h"
    "../include/mx/mxcheckbox.h"
    "../include/mx/mxchoice.h"
    "../include/mx/mxchoosecolor.h"
    "../include/mx/mxevent.h"
    "../include/mx/mxfiledialog.h"
    "../include/mx/mxglwindow.h"
    "../include/mx/mxgroupbox.h"
    "../include/mx/mximage.h"
    "../include/mx/mxinit.h"
    "../include/mx/mxlabel.h"
    "../include/mx/mxlineedit.h"
    "../include/mx/mxlinkedlist.h"
    "../include/mx/mxlistbox.h"
    "../include/mx/mxlistview.h"
    "../include/mx/mxmatsyswindow.h"
    "../include/mx/mxmenu.h"
    "../include/mx/mxmenubar.h"
    "../include/mx/mxmessagebox.h"
    "../include/mx/mxpath.h"
    "../include/mx/mxpcx.h"
    "../include/mx/mxpopupmenu.h"
    "../include/mx/mxprogressbar.h"
    "../include/mx/mxradiobutton.h"
    "../include/mx/mxscrollbar.h"
    "../include/mx/mxslider.h"
    "../include/mx/mxstring.h"
    "../include/mx/mxtab.h"
    "../include/mx/mxtga.h"
    "../include/mx/mxtogglebutton.h"
    "../include/mx/mxtooltip.h"
    "../include/mx/mxtreeview.h"
    "../include/mx/mxwidget.h"
    "../include/mx/mxwindow.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../src/common/mxbmp.cpp"
    "../src/common/mxpath.cpp"
    "../src/common/mxpcx.cpp"
    "../src/common/mxstring.cpp"
    "../src/common/mxtga.cpp"
    "../src/win32/mx.cpp"
    "../src/win32/mxbutton.cpp"
    "../src/win32/mxcheckbox.cpp"
    "../src/win32/mxchoice.cpp"
    "../src/win32/mxchoosecolor.cpp"
    "../src/win32/mxfiledialog.cpp"
    "../src/win32/mxglwindow.cpp"
    "../src/win32/mxgroupbox.cpp"
    "../src/win32/mxlabel.cpp"
    "../src/win32/mxlineedit.cpp"
    "../src/win32/mxlistbox.cpp"
    "../src/win32/mxlistview.cpp"
    "../src/win32/mxmatsyswindow.cpp"
    "../src/win32/mxmenu.cpp"
    "../src/win32/mxmenubar.cpp"
    "../src/win32/mxmessagebox.cpp"
    "../src/win32/mxpopupmenu.cpp"
    "../src/win32/mxprogressbar.cpp"
    "../src/win32/mxradiobutton.cpp"
    "../src/win32/mxscrollbar.cpp"
    "../src/win32/mxslider.cpp"
    "../src/win32/mxtab.cpp"
    "../src/win32/mxtooltip.cpp"
    "../src/win32/mxtreeview.cpp"
    "../src/win32/mxwidget.cpp"
    "../src/win32/mxwindow.cpp"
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
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "mxtk"
        TARGET_NAME_RELEASE  "mxtk"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "mxtk"
        TARGET_NAME_RELEASE  "mxtk"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./mxToolKit - Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./mxToolKit - Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./mxToolKit - Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./mxToolKit - Release"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../public"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WIN32;"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "_WIN32;"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WIN32;"
            "WIN32;"
            "_DEBUG;"
            "_WINDOWS;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "_WIN32;"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS;"
            "_CRT_SECURE_NO_WARNINGS"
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
                /Od;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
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
                /Od;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Gy;
                /W3;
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
        OUTPUT "..\\..\\..\\lib\\common\\mxtk.lib;..\\..\\..\\lib\\common\\mxtk.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\lib\\common\\mxtk.lib attrib -r ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}mxtk.lib" ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\lib\\common\\mxtk.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\lib\\common\\mxtk.lib attrib -r ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}mxtk.lib" ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\lib\\common\\mxtk.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\lib\\common\\mxtk.lib;..\\..\\..\\lib\\common\\mxtk.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\lib\\common\\mxtk.lib attrib -r ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}mxtk.lib" ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\lib\\common\\mxtk.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\lib\\common\\mxtk.lib attrib -r ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}mxtk.lib" ..\\..\\..\\lib\\common\\mxtk.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\lib\\common\\mxtk.pdb
    )
endif()

