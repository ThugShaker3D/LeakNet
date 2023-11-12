set(PROJECT_NAME hlfaceposer)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "cbase.h"
)
source_group("" FILES ${no_group_source_files})

set(Audio_Code
    "audiowaveoutput.h"
    "riff.cpp"
    "riff.h"
    "snd_audio_source.cpp"
    "snd_audio_source.h"
    "snd_wave_mixer.cpp"
    "snd_wave_mixer.h"
    "snd_wave_mixer_adpcm.cpp"
    "snd_wave_mixer_adpcm.h"
    "snd_wave_mixer_private.h"
    "snd_wave_source.cpp"
    "snd_wave_source.h"
    "sound.cpp"
    "sound.h"
)
source_group("Audio Code" FILES ${Audio_Code})

set(Choreography
    "../../game_shared/choreoactor.cpp"
    "../../game_shared/choreoactor.h"
    "../../game_shared/choreochannel.cpp"
    "../../game_shared/choreochannel.h"
    "../../game_shared/choreoevent.cpp"
    "../../game_shared/choreoevent.h"
    "../../game_shared/choreoscene.cpp"
    "../../game_shared/choreoscene.h"
    "../../game_shared/ichoreoeventcallback.h"
)
source_group("Choreography" FILES ${Choreography})

set(Resource_Files
    "resource.h"
)
source_group("Resource Files" FILES ${Resource_Files})

set(Shared_Header_Files
    "../../game_shared/bone_setup.h"
    "../../game_shared/interval.h"
    "../../game_shared/npcevent.h"
    "../../game_shared/sharedInterface.h"
    "../../public/amd3dx.h"
    "../../public/appframework/IAppSystem.h"
    "../../public/basehandle.h"
    "../../public/basetypes.h"
    "../../public/bspfile.h"
    "../../public/bspflags.h"
    "../../public/bumpvects.h"
    "../../public/characterset.h"
    "../../public/checksum_crc.h"
    "../../public/cmodel.h"
    "../../public/collisionutils.h"
    "../../public/Color.h"
    "../../public/commonmacros.h"
    "../../public/const.h"
    "../../public/convar.h"
    "../../public/engine/IEngineSound.h"
    "../../public/filesystem.h"
    "../../public/filesystem_helpers.h"
    "../../public/filesystem_tools.h"
    "../../public/gametrace.h"
    "../../public/ihandleentity.h"
    "../../public/imageloader.h"
    "../../public/interface.h"
    "../../public/irecipientfilter.h"
    "../../public/istudiorender.h"
    "../../public/keyvalues.h"
    "../../public/materialsystem/imaterial.h"
    "../../public/materialsystem/imaterialproxyfactory.h"
    "../../public/materialsystem/imaterialsystem.h"
    "../../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../../public/materialsystem/imaterialvar.h"
    "../../public/materialsystem/imesh.h"
    "../../public/materialsystem/itexture.h"
    "../../public/materialsystem/materialsystem_config.h"
    "../../public/mathlib.h"
    "../../public/mempool.h"
    "../../public/mouthinfo.h"
    "../../public/networkvar.h"
    "../../public/phyfile.h"
    "../../public/physdll.h"
    "../../public/plane.h"
    "../../public/protected_things.h"
    "../../public/s3_intrf.h"
    "../../public/soundflags.h"
    "../../public/string_t.h"
    "../../public/studio.h"
    "../../public/tgaloader.h"
    "../../public/tier0/dbg.h"
    "../../public/tier0/fasttimer.h"
    "../../public/tier0/mem.h"
    "../../public/tier0/memalloc.h"
    "../../public/tier0/memdbgoff.h"
    "../../public/tier0/memdbgon.h"
    "../../public/tier0/platform.h"
    "../../public/tier0/vprof.h"
    "../../public/utlbuffer.h"
    "../../public/utldict.h"
    "../../public/utllinkedlist.h"
    "../../public/utlmemory.h"
    "../../public/utlrbtree.h"
    "../../public/utlsymbol.h"
    "../../public/utlvector.h"
    "../../public/vcollide.h"
    "../../public/vcollide_parse.h"
    "../../public/vector.h"
    "../../public/vector2d.h"
    "../../public/vector4d.h"
    "../../public/vphysics/constraints.h"
    "../../public/vphysics_interface.h"
    "../../public/vstdlib/icommandline.h"
    "../../public/vstdlib/IKeyValuesSystem.h"
    "../../public/vstdlib/random.h"
    "../../public/vstdlib/strtools.h"
    "../../public/vstdlib/vstdlib.h"
    "../common/cmdlib.h"
    "../common/scriplib.h"
    "../hlmviewer/src/matsyswin.h"
    "../hlmviewer/src/mdlviewer.h"
    "../hlmviewer/src/physmesh.h"
    "../hlmviewer/src/studio_render.h"
    "../hlmviewer/src/studiomodel.h"
    "../hlmviewer/src/viewersettings.h"
    "../mxtk/include/mx/mx.h"
    "../mxtk/include/mx/mxbmp.h"
    "../mxtk/include/mx/mxbutton.h"
    "../mxtk/include/mx/mxcheckbox.h"
    "../mxtk/include/mx/mxchoice.h"
    "../mxtk/include/mx/mxchoosecolor.h"
    "../mxtk/include/mx/mxevent.h"
    "../mxtk/include/mx/mxfiledialog.h"
    "../mxtk/include/mx/mxglwindow.h"
    "../mxtk/include/mx/mxgroupbox.h"
    "../mxtk/include/mx/mximage.h"
    "../mxtk/include/mx/mxinit.h"
    "../mxtk/include/mx/mxlabel.h"
    "../mxtk/include/mx/mxlineedit.h"
    "../mxtk/include/mx/mxlinkedlist.h"
    "../mxtk/include/mx/mxlistbox.h"
    "../mxtk/include/mx/mxmatsyswindow.h"
    "../mxtk/include/mx/mxmenu.h"
    "../mxtk/include/mx/mxmenubar.h"
    "../mxtk/include/mx/mxmessagebox.h"
    "../mxtk/include/mx/mxpath.h"
    "../mxtk/include/mx/mxpcx.h"
    "../mxtk/include/mx/mxpopupmenu.h"
    "../mxtk/include/mx/mxprogressbar.h"
    "../mxtk/include/mx/mxradiobutton.h"
    "../mxtk/include/mx/mxscrollbar.h"
    "../mxtk/include/mx/mxslider.h"
    "../mxtk/include/mx/mxstring.h"
    "../mxtk/include/mx/mxtab.h"
    "../mxtk/include/mx/mxtga.h"
    "../mxtk/include/mx/mxtogglebutton.h"
    "../mxtk/include/mx/mxtooltip.h"
    "../mxtk/include/mx/mxtreeview.h"
    "../mxtk/include/mx/mxwidget.h"
    "../mxtk/include/mx/mxwindow.h"
    "../phonemeextractor/phonemeextractor.h"
    "../sapi51/include/sapi.h"
    "../sapi51/include/sapiddk.h"
    "../sapi51/include/spddkhlp.h"
    "../sapi51/include/spdebug.h"
    "../sapi51/include/sperror.h"
    "../sapi51/include/sphelper.h"
    "mapentities.h"
)
source_group("Shared Header Files" FILES ${Shared_Header_Files})

set(Shared_Source_Files
    "../../game_shared/bone_setup.cpp"
    "../../game_shared/iscenetokenprocessor.h"
    "../../public/characterset.cpp"
    "../../public/collisionutils.cpp"
    "../../public/filesystem_helpers.cpp"
    "../../public/filesystem_tools.cpp"
    "../../public/imageloader.cpp"
    "../../public/interface.cpp"
    "../../public/keyvalues.cpp"
    "../../public/mathlib.cpp"
    "../../public/physdll.cpp"
    "../../public/utlbuffer.cpp"
    "../common/cmdlib.cpp"
    "../common/scriplib.cpp"
    "../hlmviewer/src/physmesh.cpp"
    "../hlmviewer/src/studio_flex.cpp"
    "../hlmviewer/src/studio_render.cpp"
    "../hlmviewer/src/studio_utils.cpp"
    "../hlmviewer/src/viewersettings.cpp"
)
source_group("Shared Source Files" FILES ${Shared_Source_Files})

set(Source_Files
    "../../game_shared/expressionsample.h"
    "../../game_shared/interval.cpp"
    "../../game_shared/SoundEmitterSystemBase.cpp"
    "../../game_shared/SoundEmitterSystemBase.h"
    "../../public/checksum_crc.cpp"
    "../../public/mempool.cpp"
    "../../public/sentence.cpp"
    "../../public/sentence.h"
    "../../public/tier0/memoverride.cpp"
    "../../public/utlsymbol.cpp"
    "actorproperties.cpp"
    "actorproperties.h"
    "addsoundentry.cpp"
    "addsoundentry.h"
    "basedialogparams.cpp"
    "basedialogparams.h"
    "channelproperties.cpp"
    "channelproperties.h"
    "choiceproperties.cpp"
    "choiceproperties.h"
    "choreoview.cpp"
    "choreoview.h"
    "choreoviewcolors.h"
    "CloseCaptionManager.cpp"
    "controlpanel.cpp"
    "controlpanel.h"
    "EditPhrase.cpp"
    "EditPhrase.h"
    "eventproperties.cpp"
    "eventproperties.h"
    "expclass.cpp"
    "expclass.h"
    "expression.cpp"
    "expression.h"
    "expressionproperties.cpp"
    "expressionproperties.h"
    "expressions.cpp"
    "expressions.h"
    "expressiontool.cpp"
    "expressiontool.h"
    "faceposer_models.cpp"
    "faceposer_models.h"
    "faceposertoolwindow.cpp"
    "faceposertoolwindow.h"
    "faceposerworkspace.cpp"
    "flexpanel.cpp"
    "flexpanel.h"
    "GestureTool.cpp"
    "GestureTool.h"
    "globaleventproperties.cpp"
    "globaleventproperties.h"
    "hlfaceposer.cpp"
    "hlfaceposer.h"
    "ICloseCaptionManager.h"
    "ifaceposersound.h"
    "ifaceposerworkspace.h"
    "inputproperties.cpp"
    "inputproperties.h"
    "matsyswin.cpp"
    "matsyswin.h"
    "mdlviewer.cpp"
    "mdlviewer.h"
    "mxbitmapbutton.cpp"
    "mxbitmapbutton.h"
    "mxbitmaptools.cpp"
    "mxbitmaptools.h"
    "mxbitmapwindow.cpp"
    "mxbitmapwindow.h"
    "mxexpressionslider.cpp"
    "mxexpressionslider.h"
    "mxexpressiontab.cpp"
    "mxexpressiontab.h"
    "mxexpressiontray.cpp"
    "mxexpressiontray.h"
    "mxstatuswindow.cpp"
    "mxstatuswindow.h"
    "phonemeconverter.cpp"
    "phonemeconverter.h"
    "phonemeeditor.cpp"
    "phonemeeditor.h"
    "PhonemeEditor_CloseCaption.cpp"
    "phonemeeditorcolors.h"
    "phonemeproperties.cpp"
    "phonemeproperties.h"
    "RampTool.cpp"
    "RampTool.h"
    "SceneRampTool.cpp"
    "SceneRampTool.h"
    "soundlookup.cpp"
    "soundlookup.h"
    "tabwindow.cpp"
    "tabwindow.h"
    "timelineitem.cpp"
    "timelineitem.h"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__Choreo_Widgets
    "choreoactorwidget.cpp"
    "choreoactorwidget.h"
    "choreochannelwidget.cpp"
    "choreochannelwidget.h"
    "choreoeventwidget.cpp"
    "choreoeventwidget.h"
    "choreoglobaleventwidget.cpp"
    "choreoglobaleventwidget.h"
    "choreowidget.cpp"
    "choreowidget.h"
    "choreowidgetdrawhelper.cpp"
    "choreowidgetdrawhelper.h"
)
source_group("Source Files\\Choreo Widgets" FILES ${Source_Files__Choreo_Widgets})

set(ALL_FILES
    ${no_group_source_files}
    ${Audio_Code}
    ${Choreography}
    ${Resource_Files}
    ${Shared_Header_Files}
    ${Shared_Source_Files}
    ${Source_Files}
    ${Source_Files__Choreo_Widgets}
)

################################################################################
# Target
################################################################################
add_executable(${PROJECT_NAME} ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Tools")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hlfaceposer"
        TARGET_NAME_RELEASE  "hlfaceposer"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hlfaceposer"
        TARGET_NAME_RELEASE  "hlfaceposer"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../mxtk/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlmviewer/src;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/lipsinc;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../phonemeextractor"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../mxtk/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlmviewer/src;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/lipsinc;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../phonemeextractor"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../mxtk/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlmviewer/src;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/lipsinc;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../phonemeextractor"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../hlfaceposer;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../mxtk/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../hlmviewer/src;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/lipsinc;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../phonemeextractor"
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
            "PROTECTED_THINGS_DISABLE;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "WIN32;"
            "_WINDOWS;"
            "PROTECTED_THINGS_DISABLE;"
            "_WIN32;"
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
            "PROTECTED_THINGS_DISABLE;"
            "_WIN32;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "WIN32;"
            "_WINDOWS;"
            "PROTECTED_THINGS_DISABLE;"
            "_WIN32;"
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
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:MSVCRT;
                /NODEFAULTLIB:LIBC;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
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
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:MSVCRT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:MSVCRT;
                /NODEFAULTLIB:LIBC;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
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
        OUTPUT "..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\bin\\$(TargetName).exe;..\\..\\..\\bin\\$(TargetName).pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
        COMMAND  $<CONFIG:Release> if exist "..\\..\\..\\bin\\${TARGET_NAME}.exe" attrib -r "..\\..\\..\\bin\\${TARGET_NAME}.exe"
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\..\\bin\\${TARGET_NAME}.pdb"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    mxtoolkitwin32
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "comctl32;"
            "winmm;"
            "Msimg32"
        ">"
        "$<$<CONFIG:Release>:"
            "comctl32;"
            "winmm;"
            "Msimg32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "comctl32;"
            "winmm;"
            "Msimg32"
        ">"
        "$<$<CONFIG:Release>:"
            "comctl32;"
            "winmm;"
            "Msimg32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PRIVATE "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/lib/i386;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/./lipsinc"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/lib/i386;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/./lipsinc"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/lib/i386;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/./lipsinc"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../sapi51/lib/i386;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../../src/lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/./lipsinc"
        ">"
    )
endif()

