set(PROJECT_NAME Worldcraft)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "whatsnew.txt"
)
source_group("" FILES ${no_group_source_files})

set(Common_Header_Files
    "../engine/cache.h"
    "../game_shared/bone_setup.h"
    "../public/amd3dx.h"
    "../public/arraystack.h"
    "../public/basetypes.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cmodel.h"
    "../public/const.h"
    "../public/filesystem.h"
    "../public/imageloader.h"
    "../public/interface.h"
    "../public/mathlib.h"
    "../public/ntree.h"
    "../public/plane.h"
    "../public/s3_intrf.h"
    "../public/studio.h"
    "../public/tgaloader.h"
    "../public/tokenreader.h"
    "../public/utlbuffer.h"
    "../public/utllinkedlist.h"
    "../public/utlmemory.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vmatrix.h"
    "../public/vplane.h"
    "../public/wadtypes.h"
    "../public/worldsize.h"
    "buildnum.h"
    "entitydefs.h"
    "gdclass.h"
    "helperfactory.h"
    "helperinfo.h"
    "inputoutput.h"
    "mapsprite.h"
    "osver.h"
    "shellmessagewnd.h"
    "sprite.h"
    "texturesystem.h"
    "worldcraftbar.h"
)
source_group("Common Header Files" FILES ${Common_Header_Files})

set(Resource_Files
    "facepaint.cur"
    "res/cur00001.cur"
    "res/cur00002.cur"
    "res/cursor1.cur"
    "res/cursor2.cur"
    "res/cursor3.cur"
    "res/entity.cur"
    "res/eyedropper.cur"
    "res/handclos.cur"
    "res/handcurs.cur"
    "res/magnify.cur"
    "res/smartclick.cur"
)
source_group("Resource Files" FILES ${Resource_Files})

set(Source_Files
    "../common/builddisp.cpp"
    "../common/builddisp.h"
    "../common/disp_common.cpp"
    "../common/disp_common.h"
    "../common/disp_powerinfo.cpp"
    "../common/ivraddll.h"
    "../common/keyframe/keyframe.cpp"
    "../common/keyframe/keyframe.h"
    "../game_shared/bone_setup.cpp"
    "../public/chunkfile.cpp"
    "../public/chunkfile.h"
    "../public/collisionutils.cpp"
    "../public/collisionutils.h"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/rope_physics.cpp"
    "../public/simple_physics.cpp"
    "../public/tokenreader.cpp"
    "../public/utlbuffer.cpp"
    "../public/vmatrix.cpp"
    "activeitemlist.h"
    "anglebox.cpp"
    "anglebox.h"
    "autoselcombo.cpp"
    "autoselcombo.h"
    "axes2.cpp"
    "axes2.h"
    "blockarray.h"
    "boundbox.cpp"
    "boundbox.h"
    "brushops.cpp"
    "brushops.h"
    "bsplighting.cpp"
    "bsplighting.h"
    "bsplightingthread.cpp"
    "bsplightingthread.h"
    "buildnum.cpp"
    "camera.cpp"
    "camera.h"
    "childfrm.cpp"
    "childfrm.h"
    "clipcode.cpp"
    "clipcode.h"
    "clock.cpp"
    "controlbarids.h"
    "createarch.cpp"
    "culltreenode.cpp"
    "culltreenode.h"
    "custommessages.h"
    "dispmanager.cpp"
    "dispmanager.h"
    "dispmapimagefilter.cpp"
    "dispmapimagefilter.h"
    "disppaint.cpp"
    "disppaint.h"
    "dispsew.cpp"
    "dispsew.h"
    "dispsubdiv.cpp"
    "dispsubdiv.h"
    "dynamicdialogwnd.cpp"
    "dynamicdialogwnd.h"
    "editgameclass.cpp"
    "editgameclass.h"
    "editgameconfigs.cpp"
    "editgameconfigs.h"
    "editgroups.h"
    "entityconnection.cpp"
    "entityconnection.h"
    "error3d.h"
    "faceedit_disppage.h"
    "faceedit_materialpage.h"
    "faceeditsheet.h"
    "filesystem_wc.cpp"
    "filesystem_wc.h"
    "filtercontrol.h"
    "gamedata.cpp"
    "gamedata.h"
    "gamepalette.cpp"
    "gamepalette.h"
    "gdclass.cpp"
    "gdvar.cpp"
    "gdvar.h"
    "gizmo.cpp"
    "gizmo.h"
    "globalfunctions.h"
    "grouplist.cpp"
    "grouplist.h"
    "helperfactory.cpp"
    "helpid.h"
    "history.cpp"
    "history.h"
    "ibsplighting.h"
    "iconcombobox.cpp"
    "iconcombobox.h"
    "inputoutput.cpp"
    "keyboard.cpp"
    "keyboard.h"
    "keyvalues.cpp"
    "keyvalues.h"
    "listboxex.cpp"
    "listboxex.h"
    "loadsave_map.cpp"
    "loadsave_rmf.cpp"
    "mainfrm.cpp"
    "mainfrm.h"
    "makeprefablibrary.cpp"
    "mapdefs.h"
    "mapdoc.cpp"
    "maperrorsdlg.h"
    "mapinfodlg.h"
    "mappath.cpp"
    "mappath.h"
    "mapview.cpp"
    "mapview.h"
    "mapview2d.cpp"
    "mapview2d.h"
    "mapview3d.cpp"
    "mapview3d.h"
    "materialproxyfactory_wc.cpp"
    "materialproxyfactory_wc.h"
    "mdiclientwnd.cpp"
    "mdiclientwnd.h"
    "messagewnd.cpp"
    "messagewnd.h"
    "misc.cpp"
    "modelfactory.h"
    "mychecklistbox.h"
    "newdoctype.h"
    "newkeyvalue.h"
    "noise.cpp"
    "objectbar.cpp"
    "objectbar.h"
    "objectpage.h"
    "objectproperties.h"
    "op_complexobject.h"
    "op_entity.h"
    "op_flags.h"
    "op_groups.h"
    "op_input.h"
    "OP_Model.h"
    "op_output.h"
    "optbuild.h"
    "optconfigs.h"
    "optgeneral.h"
    "optionproperties.h"
    "options.cpp"
    "options.h"
    "opttextures.h"
    "optview2d.h"
    "optview3d.h"
    "osver.cpp"
    "pakdoc.h"
    "pakframe.h"
    "pakviewdirec.h"
    "pakviewfiles.h"
    "prefab3d.cpp"
    "prefab3d.h"
    "prefabs.cpp"
    "prefabs.h"
    "processwnd.cpp"
    "processwnd.h"
    "progdlg.h"
    "render2d.cpp"
    "render2d.h"
    "render3d.cpp"
    "render3d.h"
    "render3dms.cpp"
    "render3dms.h"
    "RenderUtils.cpp"
    "RenderUtils.h"
    "resource.h"
    "richeditctrlex.cpp"
    "richeditctrlex.h"
    "runcommands.cpp"
    "runcommands.h"
    "runmap.cpp"
    "runmap.h"
    "saveinfo.cpp"
    "saveinfo.h"
    "searchbox.h"
    "shell.h"
    "splash.cpp"
    "splash.h"
    "sprite.cpp"
    "ssolid.cpp"
    "ssolid.h"
    "statusbarids.h"
    "stdafx.cpp"
    "stdafx.h"
    "stocksolids.cpp"
    "stocksolids.h"
    "studiomodel.cpp"
    "studiomodel.h"
    "targetnamecombo.cpp"
    "targetnamecombo.h"
    "texturebar.h"
    "texturebox.cpp"
    "texturebox.h"
    "texturebrowser.h"
    "textureconverter.cpp"
    "textureconverter.h"
    "texturewindow.cpp"
    "texturewindow.h"
    "titlewnd.cpp"
    "titlewnd.h"
    "tooldefs.h"
    "undo.h"
    "undowarningdlg.h"
    "viewersettings.cpp"
    "viewersettings.h"
    "visgroup.cpp"
    "visgroup.h"
    "wndtex.h"
    "worldcraft.cpp"
    "worldcraft.h"
    "worldcraft_mathlib.cpp"
    "worldcraft_mathlib.h"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__Dialogs
    "archdlg.cpp"
    "archdlg.h"
    "dispdlg.cpp"
    "dispdlg.h"
    "editgroups.cpp"
    "editpathdlg.cpp"
    "editpathdlg.h"
    "editpathnodedlg.cpp"
    "editpathnodedlg.h"
    "editprefabdlg.cpp"
    "editprefabdlg.h"
    "entityhelpdlg.cpp"
    "entityhelpdlg.h"
    "entityreportdlg.cpp"
    "entityreportdlg.h"
    "faceedit_disppage.cpp"
    "faceedit_materialpage.cpp"
    "faceeditsheet.cpp"
    "filtercontrol.cpp"
    "gotobrushdlg.cpp"
    "gotobrushdlg.h"
    "mapanimationdlg.cpp"
    "mapanimationdlg.h"
    "mapcheckdlg.cpp"
    "mapcheckdlg.h"
    "maperrorsdlg.cpp"
    "mapinfodlg.cpp"
    "materialdlg.cpp"
    "materialdlg.h"
    "newdoctype.cpp"
    "newkeyvalue.cpp"
    "objectproperties.cpp"
    "op_entity.cpp"
    "op_flags.cpp"
    "op_groups.cpp"
    "op_input.cpp"
    "OP_Model.cpp"
    "op_output.cpp"
    "optbuild.cpp"
    "optconfigs.cpp"
    "optgeneral.cpp"
    "optionproperties.cpp"
    "opttextures.cpp"
    "optview2d.cpp"
    "optview3d.cpp"
    "pastespecialdlg.cpp"
    "pastespecialdlg.h"
    "prefabsdlg.cpp"
    "prefabsdlg.h"
    "progdlg.cpp"
    "replacetexdlg.cpp"
    "replacetexdlg.h"
    "runmapcfgdlg.cpp"
    "runmapcfgdlg.h"
    "runmapexpertdlg.cpp"
    "runmapexpertdlg.h"
    "scaleverticesdlg.cpp"
    "scaleverticesdlg.h"
    "SearchReplaceDlg.cpp"
    "SearchReplaceDlg.h"
    "selectentitydlg.cpp"
    "selectentitydlg.h"
    "selectmodedlgbar.cpp"
    "startupdlg.cpp"
    "startupdlg.h"
    "strdlg.cpp"
    "strdlg.h"
    "texturebar.cpp"
    "texturebrowser.cpp"
    "transformdlg.cpp"
    "transformdlg.h"
    "undowarningdlg.cpp"
    "worldcraftbar.cpp"
)
source_group("Source Files\\Dialogs" FILES ${Source_Files__Dialogs})

set(Source_Files__Map_classes
    "mapalignedbox.cpp"
    "mapalignedbox.h"
    "mapanimator.cpp"
    "mapanimator.h"
    "mapatom.h"
    "MapAxisHandle.cpp"
    "MapAxisHandle.h"
    "mapclass.cpp"
    "mapclass.h"
    "mapdecal.cpp"
    "mapdecal.h"
    "mapdisp.cpp"
    "mapdisp.h"
    "mapdoc.h"
    "mapentity.cpp"
    "mapentity.h"
    "mapface.cpp"
    "mapface.h"
    "mapgroup.cpp"
    "mapgroup.h"
    "maphelper.cpp"
    "mapkeyframe.cpp"
    "mapkeyframe.h"
    "maplight.cpp"
    "maplight.h"
    "maplightcone.cpp"
    "maplightcone.h"
    "mapline.cpp"
    "mapline.h"
    "mapoverlay.cpp"
    "mapoverlay.h"
    "mappoint.cpp"
    "mappoint.h"
    "mappointhandle.cpp"
    "mappointhandle.h"
    "mapquadbounds.cpp"
    "mapquadbounds.h"
    "mapsidelist.cpp"
    "mapsidelist.h"
    "mapsolid.cpp"
    "mapsolid.h"
    "mapsphere.cpp"
    "mapsphere.h"
    "mapsprite.cpp"
    "mapstudiomodel.cpp"
    "mapstudiomodel.h"
    "mapworld.cpp"
    "mapworld.h"
)
source_group("Source Files\\Map classes" FILES ${Source_Files__Map_classes})

set(Source_Files__Shell
    "shell.cpp"
    "shellmessagewnd.cpp"
)
source_group("Source Files\\Shell" FILES ${Source_Files__Shell})

set(Source_Files__Texture/materials_system
    "../public/imageloader.cpp"
    "../public/tgaloader.cpp"
    "dummytexture.cpp"
    "dummytexture.h"
    "ieditortexture.h"
    "material.cpp"
    "material.h"
    "texture.cpp"
    "texture.h"
    "texturesystem.cpp"
    "wadtexture.cpp"
    "wadtexture.h"
)
source_group("Source Files\\Texture/materials system" FILES ${Source_Files__Texture/materials_system})

set(Source_Files__Tools
    "box3d.cpp"
    "box3d.h"
    "tool3d.cpp"
    "tool3d.h"
    "ToolAxisHandle.cpp"
    "ToolAxisHandle.h"
    "ToolBlock.cpp"
    "ToolBlock.h"
    "ToolCamera.cpp"
    "ToolCamera.h"
    "ToolClipper.cpp"
    "ToolClipper.h"
    "ToolCordon.cpp"
    "ToolCordon.h"
    "ToolDecal.cpp"
    "ToolDecal.h"
    "tooldisplace.cpp"
    "tooldisplace.h"
    "ToolEntity.cpp"
    "ToolEntity.h"
    "toolinterface.h"
    "ToolMagnify.cpp"
    "ToolMagnify.h"
    "ToolManager.cpp"
    "ToolManager.h"
    "ToolMaterial.cpp"
    "ToolMaterial.h"
    "ToolMorph.cpp"
    "ToolMorph.h"
    "ToolOverlay.cpp"
    "ToolOverlay.h"
    "ToolPath.cpp"
    "ToolPath.h"
    "ToolPickAngles.cpp"
    "ToolPickAngles.h"
    "ToolPickEntity.cpp"
    "ToolPickEntity.h"
    "toolpickface.cpp"
    "toolpickface.h"
    "ToolPointHandle.cpp"
    "ToolPointHandle.h"
    "ToolSelection.cpp"
    "ToolSelection.h"
    "ToolSphere.cpp"
    "ToolSphere.h"
)
source_group("Source Files\\Tools" FILES ${Source_Files__Tools})

set(ALL_FILES
    ${no_group_source_files}
    ${Common_Header_Files}
    ${Resource_Files}
    ${Source_Files}
    ${Source_Files__Dialogs}
    ${Source_Files__Map_classes}
    ${Source_Files__Shell}
    ${Source_Files__Texture/materials_system}
    ${Source_Files__Tools}
)

################################################################################
# Target
################################################################################
add_executable(${PROJECT_NAME} ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/stdafx.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
set_target_properties(${PROJECT_NAME} PROPERTIES
    VS_GLOBAL_KEYWORD "MFCProj"
)
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "wc"
        TARGET_NAME_RELEASE  "wc"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "wc"
        TARGET_NAME_RELEASE  "wc"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Worldcraft___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Worldcraft___Win32_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Worldcraft___Win32_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Worldcraft___Win32_Release"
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
            "$ENV{UM_IncludePath};"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/shaderdll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/ShaderDLL;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/iostream;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../engine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared"
        ">"
        "$<$<CONFIG:Release>:"
            "$ENV{UM_IncludePath};"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../engine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "$ENV{UM_IncludePath};"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/shaderdll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/ShaderDLL;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/iostream;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../engine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared"
        ">"
        "$<$<CONFIG:Release>:"
            "$ENV{UM_IncludePath};"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../engine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common/materialsystem;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared"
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
            "USE_MATERIAL_SYSTEM;"
            "_WIN32;"
            "_WINDOWS;"
            "VALVE;"
            "IMAGE_LOADER_NO_DXTC;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "USE_MATERIAL_SYSTEM;"
            "_WIN32;"
            "_WINDOWS;"
            "VALVE;"
            "IMAGE_LOADER_NO_DXTC;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "USE_MATERIAL_SYSTEM;"
            "_WIN32;"
            "_WINDOWS;"
            "VALVE;"
            "IMAGE_LOADER_NO_DXTC;"
            "PROTECTED_THINGS_DISABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "USE_MATERIAL_SYSTEM;"
            "_WIN32;"
            "_WINDOWS;"
            "VALVE;"
            "IMAGE_LOADER_NO_DXTC;"
            "PROTECTED_THINGS_DISABLE;"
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
                /W3;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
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
                /W3;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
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
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../common/builddisp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../common/disp_common.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../common/disp_powerinfo.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../common/keyframe/keyframe.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/bone_setup.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/chunkfile.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/collisionutils.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/imageloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/rope_physics.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/simple_physics.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/tgaloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/tokenreader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlbuffer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/vmatrix.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(buildnum.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(camera.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(filesystem_wc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(helperfactory.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(render3d.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(saveinfo.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(viewersettings.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(worldcraft_mathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:nafxcwd.lib;
                /NODEFAULTLIB:Libcmtd.lib;
                /NOLOGO;
                /STACK:10485760;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:nafxcw.lib;
                /NODEFAULTLIB:Libcmt.lib;
                /NOLOGO;
                /STACK:10485760;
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
                /NODEFAULTLIB:nafxcwd.lib;
                /NODEFAULTLIB:Libcmtd.lib;
                /NOLOGO;
                /STACK:10485760;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:nafxcw.lib;
                /NODEFAULTLIB:Libcmt.lib;
                /NOLOGO;
                /STACK:10485760;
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
        OUTPUT "..\\..\\bin\\wc.exe;..\\..\\bin\\wc.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\wc.exe attrib -r ..\\..\\bin\\wc.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}wc.exe" copy "${OUTPUT_DIRECTORY}wc.exe" ..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\bin\\wc.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\wc.exe attrib -r ..\\..\\bin\\wc.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}wc.exe" copy "${OUTPUT_DIRECTORY}wc.exe" ..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\bin\\wc.pdb"
        COMMENT "Copying executable..."
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\wc.exe;..\\..\\bin\\wc.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\bin\\wc.exe attrib -r ..\\..\\bin\\wc.exe
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}wc.exe" copy "${OUTPUT_DIRECTORY}wc.exe" ..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\bin\\wc.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\bin\\wc.exe attrib -r ..\\..\\bin\\wc.exe
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}wc.exe" copy "${OUTPUT_DIRECTORY}wc.exe" ..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\bin\\wc.pdb"
        COMMENT "Copying executable..."
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm;"
            "rpcrt4;"
            "nafxcwd;"
            "Libcmtd"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm;"
            "opengl32;"
            "glu32;"
            "rpcrt4;"
            "nafxcw;"
            "Libcmt"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm;"
            "rpcrt4;"
            "nafxcwd;"
            "Libcmtd"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm;"
            "opengl32;"
            "glu32;"
            "rpcrt4;"
            "nafxcw;"
            "Libcmt"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
    )
endif()

