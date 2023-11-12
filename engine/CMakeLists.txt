set(PROJECT_NAME engine)

################################################################################
# Source groups
################################################################################
set(.255cAudio255cPrivate__.255cAudio255cPrivate_Headers
    "audio/private/circularbuffer.h"
    "audio/private/eax.h"
    "audio/private/snd_asm_i386.h"
    "audio/private/snd_channels.h"
    "audio/private/snd_convars.h"
    "audio/private/snd_dev_direct.h"
    "audio/private/snd_dev_wave.h"
    "audio/private/snd_dma.h"
    "audio/private/snd_env_fx.h"
    "audio/private/snd_fixedint.h"
    "audio/private/snd_mix_buf.h"
    "audio/private/snd_sfx.h"
    "audio/private/snd_wave_mixer.h"
    "audio/private/snd_wave_mixer_adpcm.h"
    "audio/private/snd_wave_mixer_private.h"
    "audio/private/snd_wave_source.h"
    "audio/private/snd_wave_temp.h"
    "audio/private/sound_private.h"
    "audio/private/voice_gain.h"
    "audio/private/voice_mixer_controls.h"
    "audio/private/voice_sound_engine_interface.h"
    "audio/private/voice_wavefile.h"
    "audio/private/vox_private.h"
)
source_group(".%255cAudio%255cPrivate\\.%255cAudio%255cPrivate: Headers" FILES ${.255cAudio255cPrivate__.255cAudio255cPrivate_Headers})

set(.255cAudio255cPrivate__.255cAudio255cPrivate_Source
    "audio/private/circularbuffer.cpp"
    "audio/private/snd_audio_source.cpp"
    "audio/private/snd_dev_direct.cpp"
    "audio/private/snd_dev_wave.cpp"
    "audio/private/snd_dma.cpp"
    "audio/private/snd_mem.cpp"
    "audio/private/snd_mix.cpp"
    "audio/private/snd_mixa.s"
    "audio/private/snd_mp3_source.cpp"
    "audio/private/snd_sentence_mixer.cpp"
    "audio/private/snd_wave_data.cpp"
    "audio/private/snd_wave_mixer.cpp"
    "audio/private/snd_wave_mixer_adpcm.cpp"
    "audio/private/snd_wave_mixer_mp3.cpp"
    "audio/private/snd_wave_source.cpp"
    "audio/private/snd_wave_temp.cpp"
    "audio/private/snd_win.cpp"
    "audio/private/voice.cpp"
    "audio/private/voice_gain.cpp"
    "audio/private/voice_mixer_controls.cpp"
    "audio/private/voice_record_dsound.cpp"
    "audio/private/voice_sound_engine_interface.cpp"
    "audio/private/voice_wavefile.cpp"
    "audio/private/vox.cpp"
)
source_group(".%255cAudio%255cPrivate\\.%255cAudio%255cPrivate: Source" FILES ${.255cAudio255cPrivate__.255cAudio255cPrivate_Source})

set(.255cAudio255cPublic
    "audio/public/ivoicecodec.h"
    "audio/public/ivoicerecord.h"
    "audio/public/snd_audio_source.h"
    "audio/public/snd_device.h"
    "audio/public/snd_io.h"
    "audio/public/sound.h"
    "audio/public/soundservice.h"
    "audio/public/voice.h"
    "audio/public/vox.h"
)
source_group(".%255cAudio%255cPublic" FILES ${.255cAudio255cPublic})

set(Header_Files
    "../common/disp_common.h"
    "../common/disp_powerinfo.h"
    "../common/dispcoll_common.h"
    "../common/optimize.h"
    "../common/protocol.h"
    "../public/bsptreedata.h"
    "../public/collisionutils.h"
    "../public/dll_state.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/ishadowmgr.h"
    "../public/engine_hlds_api.h"
    "../public/engine_launcher_api.h"
    "../public/exefuncs.h"
    "../public/filesystem.h"
    "../public/icliententity.h"
    "../public/idedicatedexports.h"
    "../public/inetworkstringtableclient.h"
    "../public/inetworkstringtableserver.h"
    "../public/iscratchpad3d.h"
    "../public/iserverentity.h"
    "../public/ispatialpartition.h"
    "../public/istudiorender.h"
    "../public/ivoicetweak.h"
    "../public/launcher_int.h"
    "../public/mem_fgets.h"
    "../public/modes.h"
    "../public/networkstringtabledefs.h"
    "../public/nmatrix.h"
    "../public/nvector.h"
    "../public/protected_things.h"
    "../public/savegame_version.h"
    "../public/scratchpad3d.h"
    "../public/soundinfo.h"
    "../public/surfinfo.h"
    "../public/tgawriter.h"
    "../public/trace.h"
    "../public/utlfixedlinkedlist.h"
    "../public/utlfixedmemory.h"
    "../public/utlsymbol.h"
    "ASM_I386.H"
    "audio/private/snd_mp3_source.h"
    "audio/private/snd_wave_data.h"
    "bitbuf_errorhandler.h"
    "bugreporter.h"
    "cache.h"
    "cdll_engine_int.h"
    "changeframelist.h"
    "checksum_engine.h"
    "cl_entityreport.h"
    "cl_ents.h"
    "cl_ents_parse.h"
    "cl_localnetworkbackdoor.h"
    "cl_main.h"
    "cl_parse.h"
    "cl_parse_event.h"
    "cl_pred.h"
    "cl_servercache.h"
    "client.h"
    "cmd.h"
    "cmodel_engine.h"
    "cmodel_private.h"
    "color.h"
    "colorquant.h"
    "conprint.h"
    "conproc.h"
    "console.h"
    "cvar.h"
    "debug_leafvis.h"
    "debugoverlay.h"
    "decal.h"
    "decal_clip.h"
    "decal_private.h"
    "demo.h"
    "disp.h"
    "disp_defs.h"
    "disp_helpers.h"
    "disp_leaflink.h"
    "dispbuild.h"
    "dispchain.h"
    "displaystats.h"
    "dispnode.h"
    "draw.h"
    "dt.h"
    "dt_encode.h"
    "dt_instrumentation.h"
    "dt_instrumentation_server.h"
    "dt_localtransfer.h"
    "dt_recv_decoder.h"
    "dt_recv_eng.h"
    "dt_send_eng.h"
    "dt_stack.h"
    "dt_test.h"
    "enginesingleuserfilter.h"
    "EngineSoundInternal.h"
    "enginestats.h"
    "enginetrace.h"
    "filesystem_engine.h"
    "filter.h"
    "frame.h"
    "framesnapshot.h"
    "game_interface.h"
    "gameeventmanager.h"
    "getintersectingsurfaces_struct.h"
    "gl_cvars.h"
    "gl_drawlights.h"
    "gl_hw.h"
    "gl_lightmap.h"
    "gl_matsysiface.h"
    "gl_model.h"
    "gl_model_private.h"
    "gl_rmain.h"
    "gl_rsurf.h"
    "gl_shader.h"
    "gl_shaderutil.h"
    "gl_texture.h"
    "gl_warp_sin.h"
    "gl_water.h"
    "glquake.h"
    "host.h"
    "host_cmd.h"
    "host_jmp.h"
    "host_saverestore.h"
    "host_state.h"
    "hud_handlers.h"
    "idispinfo.h"
    "info.h"
    "ispatialpartitioninternal.h"
    "keys.h"
    "l_studio.h"
    "lightcache.h"
    "llist.hpp"
    "LocalNetworkBackdoor.h"
    "lowpassstream.h"
    "master.h"
    "materialproxyfactory.h"
    "mem.h"
    "modelgen.h"
    "modelloader.h"
    "net.h"
    "net_synctags.h"
    "networkstringtable.h"
    "networkstringtableclient.h"
    "networkstringtablecontainerclient.h"
    "networkstringtablecontainerserver.h"
    "networkstringtableitem.h"
    "networkstringtableserver.h"
    "Overlay.h"
    "packed_entity.h"
    "packedentityarray.h"
    "pr_edict.h"
    "precache.h"
    "procinfo.h"
    "profile.h"
    "profiling.h"
    "progs.h"
    "r_areaportal.h"
    "r_efxextern.h"
    "r_local.h"
    "recventlist.h"
    "render.h"
    "sbar.h"
    "screen.h"
    "server.h"
    "shadowmgr.h"
    "spritegn.h"
    "staticpropmgr.h"
    "studio_internal.h"
    "sv_ents_write.h"
    "sv_filter.h"
    "sv_log.h"
    "sv_main.h"
    "sv_packedentities.h"
    "sv_precache.h"
    "sys.h"
    "sys_dll.h"
    "sysexternal.h"
    "terrainmod_functions.h"
    "testscriptmgr.h"
    "textures.h"
    "tmessage.h"
    "traceinit.h"
    "usermsg.h"
    "vengineserver_impl.h"
    "vgui_basepanel.h"
    "vgui_DebugSystemPanel.h"
    "vgui_int.h"
    "vid.h"
    "view.h"
    "vprof_engine.h"
    "winquake.h"
    "world.h"
    "zone.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Header_Files__Audio_Headers
    "clientsound_impl.h"
)
source_group("Header Files\\Audio Headers" FILES ${Header_Files__Audio_Headers})

set(Public_Headers
    "../common/authchallenge.h"
    "../common/builddisp.h"
    "../common/common.h"
    "../common/con_nprint.h"
    "../common/event_system.h"
    "../common/GameUI/IGameConsole.h"
    "../common/qlimits.h"
    "../common/quakedef.h"
    "../common/vmodes.h"
    "../common/vstring.h"
    "../gameui/GameUI_Interface.h"
    "../public/amd3dx.h"
    "../public/anorms.h"
    "../public/appframework/IAppSystem.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cdll_int.h"
    "../public/characterset.h"
    "../public/checksum_crc.h"
    "../public/checksum_md5.h"
    "../public/client_class.h"
    "../public/client_command.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/coordsize.h"
    "../public/crtmemdebug.h"
    "../public/custom.h"
    "../public/datamap.h"
    "../Public/dbg/dbg.h"
    "../public/dlight.h"
    "../public/edict.h"
    "../public/editor_sendcommand.h"
    "../public/eiface.h"
    "../public/engine/icollideable.h"
    "../public/engine/iprops.h"
    "../public/engine/ivdebugoverlay.h"
    "../public/engine/ivmodelrender.h"
    "../public/event_flags.h"
    "../public/gamebspfile.h"
    "../public/ibsppack.h"
    "../public/iclientcollideable.h"
    "../public/icliententitylist.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientthinkable.h"
    "../public/iclientunknown.h"
    "../public/icreatevfont.h"
    "../public/icvar.h"
    "../public/iefx.h"
    "../public/ienginevgui.h"
    "../public/IGameUIFuncs.h"
    "../public/imageloader.h"
    "../public/inetgraph.h"
    "../public/interface.h"
    "../public/iprediction.h"
    "../public/iregistry.h"
    "../public/iservernetworkable.h"
    "../public/ivguicenterprint.h"
    "../public/ivoiceserver.h"
    "../public/ivrenderview.h"
    "../public/ivtex.h"
    "../public/kbutton.h"
    "../public/keydefs.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialproxyfactory.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialsystemstats.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/materialsystem/materialsystem_config.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/mouthinfo.h"
    "../public/netadr.h"
    "../public/overlaytext.h"
    "../public/phyfile.h"
    "../public/plane.h"
    "../Public/platform/fasttimer.h"
    "../Public/platform/platform.h"
    "../public/platform/vcr_shared.h"
    "../public/platform/vcrmode.h"
    "../public/r_efx.h"
    "../public/riff.h"
    "../public/s3_intrf.h"
    "../public/sentence.h"
    "../public/server_class.h"
    "../public/shake.h"
    "../public/soundflags.h"
    "../public/string_t.h"
    "../public/studio.h"
    "../public/terrainmod.h"
    "../public/tgaloader.h"
    "../public/usercmd.h"
    "../public/utlbidirectionalset.h"
    "../public/utlbuffer.h"
    "../public/utldict.h"
    "../public/utllinkedlist.h"
    "../public/utlmemory.h"
    "../public/utlrbtree.h"
    "../public/UtlSortVector.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/view_shared.h"
    "../public/vmatrix.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/worldsize.h"
    "../vgui2/controls/VGUI_Controls.h"
    "../vgui2/controls/VGUI_EditablePanel.h"
    "../vgui2/controls/VGUI_FocusNavGroup.h"
    "../vgui2/controls/VGUI_Panel.h"
    "../vgui2/controls/VGUI_PHandle.h"
    "../vgui2/include/VGUI.h"
    "../vgui2/include/VGUI_Color.h"
    "../vgui2/include/VGUI_Cursor.h"
    "../vgui2/include/VGUI_Dar.h"
    "../vgui2/include/VGUI_IClientPanel.h"
    "../vgui2/include/VGUI_IHTML.h"
    "../vgui2/include/VGUI_IImage.h"
    "../vgui2/include/VGUI_IInput.h"
    "../vgui2/include/VGUI_ILocalize.h"
    "../vgui2/include/VGUI_IPanel.h"
    "../vgui2/include/VGUI_IScheme.h"
    "../vgui2/include/VGUI_ISurface.h"
    "../vgui2/include/VGUI_IVGui.h"
    "../vgui2/include/VGUI_KeyCode.h"
    "../vgui2/include/VGUI_KeyValues.h"
    "../vgui2/include/VGUI_MessageMap.h"
    "../vgui2/include/VGUI_MouseCode.h"
    "iengine.h"
    "igame.h"
    "ivideomode.h"
)
source_group("Public Headers" FILES ${Public_Headers})

set(Source_Files
    "../common/builddisp.cpp"
    "../common/disp_common.cpp"
    "../common/disp_powerinfo.cpp"
    "../common/dispcoll_common.cpp"
    "../common/proto_oob.h"
    "../common/proto_version.h"
    "../common/vstring.cpp"
    "../public/bitbuf.cpp"
    "../public/bsptreedata.cpp"
    "../public/bumpvects.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_md5.cpp"
    "../public/collisionutils.cpp"
    "../public/convar.cpp"
    "../public/crtmemdebug.cpp"
    "../public/dt_recv.cpp"
    "../public/dt_send.cpp"
    "../public/editor_sendcommand.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/measure_section.cpp"
    "../public/mem_fgets.cpp"
    "../public/mempool.cpp"
    "../public/networkvar.cpp"
    "../public/registry.cpp"
    "../public/scratchpad3d.cpp"
    "../public/sentence.cpp"
    "../public/tgawriter.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlsymbol.cpp"
    "../public/vallocator.cpp"
    "../public/vmatrix.cpp"
    "audio/private/snd_dsp.cpp"
    "baseautocompletefilelist.cpp"
    "baseautocompletefilelist.h"
    "bitbuf_errorhandler.cpp"
    "bugreporter.cpp"
    "buildnum.cpp"
    "cd.cpp"
    "cd.h"
    "cd_internal.h"
    "cdll_engine_int.cpp"
    "cdll_exp.cpp"
    "changeframelist.cpp"
    "checksum_engine.cpp"
    "cl_demo.cpp"
    "cl_demoaction.cpp"
    "cl_demoaction.h"
    "cl_demoaction_types.cpp"
    "cl_demoaction_types.h"
    "cl_demoactioneditors.cpp"
    "cl_demoactioneditors.h"
    "cl_demoactionmanager.cpp"
    "cl_demoactionmanager.h"
    "cl_demoeditorpanel.cpp"
    "cl_demoeditorpanel.h"
    "cl_demosmootherpanel.cpp"
    "cl_demosmootherpanel.h"
    "cl_demosmoothing.h"
    "cl_demouipanel.cpp"
    "cl_demouipanel.h"
    "cl_entityreport.cpp"
    "cl_ents.cpp"
    "cl_ents_parse.cpp"
    "cl_localnetworkbackdoor.cpp"
    "cl_main.cpp"
    "cl_null.cpp"
    "cl_parse.cpp"
    "cl_parse_event.cpp"
    "cl_pred.cpp"
    "client.cpp"
    "cmd.cpp"
    "cmodel.cpp"
    "cmodel_bsp.cpp"
    "cmodel_disp.cpp"
    "common.cpp"
    "conproc.cpp"
    "console.cpp"
    "CSharedModelLoader.cpp"
    "CSharedModelLoader.h"
    "cspatialpartition.cpp"
    "cvar.cpp"
    "debug_leafvis.cpp"
    "debugoverlay.cpp"
    "decal_clip.cpp"
    "decals.cpp"
    "dinput.cpp"
    "dinput.h"
    "disp.cpp"
    "disp_defs.cpp"
    "disp_helpers.cpp"
    "disp_interface.cpp"
    "disp_leaflink.cpp"
    "disp_mapload.cpp"
    "dispbuild.cpp"
    "dispchain.cpp"
    "displaystats.cpp"
    "dt.cpp"
    "dt_common_eng.cpp"
    "dt_common_eng.h"
    "dt_encode.cpp"
    "dt_instrumentation.cpp"
    "dt_instrumentation_server.cpp"
    "dt_localtransfer.cpp"
    "dt_recv_decoder.cpp"
    "dt_recv_eng.cpp"
    "dt_send_eng.cpp"
    "dt_stack.cpp"
    "dt_test.cpp"
    "enginebugreporter.h"
    "enginesingleuserfilter.cpp"
    "enginestats.cpp"
    "enginetrace.cpp"
    "filesystem_engine.cpp"
    "GameEventManager.cpp"
    "gametrace_engine.cpp"
    "gl_draw.cpp"
    "gl_drawlights.cpp"
    "gl_lightmap.cpp"
    "gl_matsysiface.cpp"
    "gl_rlight.cpp"
    "gl_rmain.cpp"
    "gl_rmisc.cpp"
    "gl_rsurf.cpp"
    "gl_screen.cpp"
    "gl_shader.cpp"
    "gl_test.cpp"
    "gl_vidnt.cpp"
    "gl_warp.cpp"
    "glquake.cpp"
    "host.cpp"
    "host_cmd.cpp"
    "host_listmaps.cpp"
    "host_saverestore.cpp"
    "host_state.cpp"
    "info.cpp"
    "initmathlib.cpp"
    "IOcclusionSystem.h"
    "ithread.h"
    "keys.cpp"
    "l_studio.cpp"
    "lightcache.cpp"
    "LocalNetworkBackdoor.cpp"
    "materialproxyfactory.cpp"
    "matsys_interface.cpp"
    "mod_vis.cpp"
    "ModelInfo.cpp"
    "ModelInfo.h"
    "modelloader.cpp"
    "net_chan.cpp"
    "net_synctags.cpp"
    "net_ws.cpp"
    "netgraph.cpp"
    "networkstringtable.cpp"
    "networkstringtableclient.cpp"
    "NetworkStringTableItem.cpp"
    "networkstringtableserver.cpp"
    "OcclusionSystem.cpp"
    "Overlay.cpp"
    "packed_entity.cpp"
    "pr_edict.cpp"
    "precache.cpp"
    "quakedef.cpp"
    "r_areaportal.cpp"
    "r_efx.cpp"
    "r_linefile.cpp"
    "randomstream.cpp"
    "recventlist.cpp"
    "shadowmgr.cpp"
    "staticpropmgr.cpp"
    "sv_ents_write.cpp"
    "sv_filter.cpp"
    "sv_framesnapshot.cpp"
    "sv_log.cpp"
    "sv_main.cpp"
    "sv_master.cpp"
    "sv_packedentities.cpp"
    "sv_phys.cpp"
    "sv_precache.cpp"
    "sv_rcom.cpp"
    "sv_redirect.cpp"
    "sv_user.cpp"
    "sys_dll.cpp"
    "sys_dll2.cpp"
    "sys_engine.cpp"
    "sys_getmodes.cpp"
    "sys_mainwind.cpp"
    "sys_mainwind.h"
    "terrainmod_functions.cpp"
    "testscriptmgr.cpp"
    "thread.cpp"
    "tmessage.cpp"
    "traceinit.cpp"
    "vengineserver_impl.cpp"
    "vgui_basepanel.cpp"
    "vgui_baseui_interface.cpp"
    "vgui_baseui_interface.h"
    "vgui_DebugSystemPanel.cpp"
    "vgui_int.cpp"
    "view.cpp"
    "voiceserver_impl.cpp"
    "vprof_engine.cpp"
    "world.cpp"
    "zone.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__Audio_Code
    "../public/riff.cpp"
    "EngineSoundClient.cpp"
    "EngineSoundServer.cpp"
    "engsoundservice.cpp"
    "snd_io.cpp"
)
source_group("Source Files\\Audio Code" FILES ${Source_Files__Audio_Code})

set(ALL_FILES
    ${.255cAudio255cPrivate__.255cAudio255cPrivate_Headers}
    ${.255cAudio255cPrivate__.255cAudio255cPrivate_Source}
    ${.255cAudio255cPublic}
    ${Header_Files}
    ${Header_Files__Audio_Headers}
    ${Public_Headers}
    ${Source_Files}
    ${Source_Files__Audio_Code}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/EngineStuff")

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "engine"
        TARGET_NAME_RELEASE  "engine"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "engine"
        TARGET_NAME_RELEASE  "engine"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./GLDebug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./GLRelease"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./GLDebug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./GLRelease"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./GLDebug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./GLRelease"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./GLDebug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./GLRelease"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "engine"
        ARCHIVE_OUTPUT_NAME_RELEASE  "engine"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "engine"
        ARCHIVE_OUTPUT_NAME_RELEASE  "engine"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/audio/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/audio/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/audio/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/audio/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls"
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
            "fopen=dont_use_fopen;"
            "USE_CONVARS;"
            "WIN32;"
            "VOICE_OVER_IP;"
            "BUMPMAP;"
            "_WINDOWS;"
            "__USEA3D;"
            "_ADD_EAX_;"
            "ENGINE_DLL;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "fopen=dont_use_fopen;"
            "USE_CONVARS;"
            "WIN32;"
            "VOICE_OVER_IP;"
            "BUMPMAP;"
            "_WINDOWS;"
            "__USEA3D;"
            "_ADD_EAX_;"
            "ENGINE_DLL;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "USE_CONVARS;"
            "WIN32;"
            "VOICE_OVER_IP;"
            "BUMPMAP;"
            "_WINDOWS;"
            "__USEA3D;"
            "_ADD_EAX_;"
            "ENGINE_DLL;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "fopen=dont_use_fopen;"
            "USE_CONVARS;"
            "WIN32;"
            "VOICE_OVER_IP;"
            "BUMPMAP;"
            "_WINDOWS;"
            "__USEA3D;"
            "_ADD_EAX_;"
            "ENGINE_DLL;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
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
                /Gm;
                /Od;
                /W4;
                /ZI;
                /GR;
                /GM
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot;
                /GR;
                /GM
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
                /W4;
                /ZI;
                /GR;
                /GM
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                /W4;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
                /Ot;
                /GR;
                /GM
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
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../common/builddisp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../common/dispcoll_common.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../common/disp_common.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../common/disp_powerinfo.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../common/vstring.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/bitbuf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/bsptreedata.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/bumpvects.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/checksum_crc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/checksum_md5.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/collisionutils.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/convar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/crtmemdebug.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/dt_recv.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/dt_send.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/editor_sendcommand.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/imageloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/mathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/measure_section.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/mempool.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/mem_fgets.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/networkvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/registry.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/riff.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/scratchpad3d.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/sentence.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/tgawriter.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/tier0/memoverride.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlbuffer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/vallocator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(../public/vmatrix.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/circularbuffer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_audio_source.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_dev_direct.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_dev_wave.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_dma.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_dsp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_mem.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_mix.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_mp3_source.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_sentence_mixer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_data.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_mixer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_mixer_adpcm.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_mixer_mp3.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_source.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_wave_temp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/snd_win.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice_gain.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice_mixer_controls.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice_record_dsound.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice_sound_engine_interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/voice_wavefile.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(audio/private/vox.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(baseautocompletefilelist.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(bitbuf_errorhandler.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(bugreporter.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(buildnum.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cd.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cdll_engine_int.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cdll_exp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(changeframelist.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(checksum_engine.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(client.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demo.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demoaction.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demoactioneditors.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demoactionmanager.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demoaction_types.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demoeditorpanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demosmootherpanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_demouipanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_entityreport.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_ents.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_ents_parse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_localnetworkbackdoor.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_main.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_null.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_parse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_parse_event.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cl_pred.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cmd.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cmodel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cmodel_bsp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cmodel_disp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(common.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(conproc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(console.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cspatialpartition.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(cvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(debugoverlay.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(debug_leafvis.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(decals.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(decal_clip.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dinput.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dispbuild.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dispchain.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(displaystats.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp_defs.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp_interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp_leaflink.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(disp_mapload.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_common_eng.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_encode.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_instrumentation.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_instrumentation_server.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_localtransfer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_recv_decoder.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_recv_eng.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_send_eng.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_stack.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(dt_test.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(enginesingleuserfilter.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(EngineSoundClient.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(EngineSoundServer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(enginestats.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(enginetrace.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(engsoundservice.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(filesystem_engine.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(GameEventManager.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gametrace_engine.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(glquake.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_draw.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_drawlights.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_lightmap.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(gl_matsysiface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_rlight.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_rmain.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(gl_rmisc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_rsurf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_screen.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_shader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_test.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_vidnt.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(gl_warp.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(host.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(host_cmd.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(host_listmaps.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(host_saverestore.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(host_state.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(info.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(initmathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(keys.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(lightcache.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(LocalNetworkBackdoor.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(l_studio.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(materialproxyfactory.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(matsys_interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(ModelInfo.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(modelloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(mod_vis.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(netgraph.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(networkstringtable.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(networkstringtableclient.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(NetworkStringTableItem.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(networkstringtableserver.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(net_chan.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(net_synctags.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(net_ws.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(OcclusionSystem.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(Overlay.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(packed_entity.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(precache.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(pr_edict.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(quakedef.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(randomstream.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(recventlist.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(r_areaportal.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(r_efx.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(r_linefile.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(shadowmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(snd_io.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(staticpropmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_ents_write.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_filter.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_framesnapshot.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_log.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_main.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_master.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_packedentities.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_phys.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_precache.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_rcom.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_redirect.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sv_user.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(sys_dll.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sys_dll2.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sys_engine.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sys_getmodes.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(sys_mainwind.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(terrainmod_functions.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(testscriptmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(thread.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(tmessage.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(traceinit.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(vengineserver_impl.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(vgui_basepanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(vgui_baseui_interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(vgui_DebugSystemPanel.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM;/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM;/Y-"
            ">"
        )
    endif()
    source_file_compile_options(vgui_int.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(view.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(voiceserver_impl.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(vprof_engine.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(world.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/GM;/GM"
            ">"
            "$<$<CONFIG:Release>:"
                "/GM;/GM"
            ">"
        )
    endif()
    source_file_compile_options(zone.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:libcmt.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NODEFAULTLIB:libc;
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
                /NODEFAULTLIB:libcmt.lib;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NODEFAULTLIB:libc;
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
        OUTPUT "..\\..\\bin\\engine.dll;..\\..\\bin\\engine.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist  ..\\..\\bin\\engine.dll attrib -r ..\\..\\bin\\engine.dll
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\engine.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}engine.pdb" copy "${OUTPUT_DIRECTORY}engine.pdb" ..\\..\\bin\\engine.pdb
        COMMAND  $<CONFIG:Release> if exist  ..\\..\\bin\\engine.dll attrib -r ..\\..\\bin\\engine.dll
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\engine.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}engine.pdb" copy "${OUTPUT_DIRECTORY}engine.pdb" ..\\..\\bin\\engine.pdb
        COMMENT "Copying to game dir"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\bin\\engine.dll;..\\..\\bin\\engine.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist  ..\\..\\bin\\engine.dll attrib -r ..\\..\\bin\\engine.dll
        COMMAND    $<CONFIG:Debug> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\engine.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}engine.pdb" copy "${OUTPUT_DIRECTORY}engine.pdb" ..\\..\\bin\\engine.pdb
        COMMAND  $<CONFIG:Release> if exist  ..\\..\\bin\\engine.dll attrib -r ..\\..\\bin\\engine.dll
        COMMAND  $<CONFIG:Release> if exist "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\bin\\engine.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}engine.pdb" copy "${OUTPUT_DIRECTORY}engine.pdb" ..\\..\\bin\\engine.pdb
        COMMENT "Copying to game dir"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    GameUI
    StudioRender
    client_cstrike
    client_hl1
    client_hl2
    client_tf2
    game_controls
    server_cstrike
    server_hl1
    server_hl2
    server_tf2
    shaderapidx8
    stdshader_dbg
    stdshader_dx6
    stdshader_dx7
    stdshader_dx8
    stdshader_dx9
    stdshader_hdr_dx9
    tier0
    vgui_controls
    vphysics
    vstdlib
    vtf
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "vgui_controls;"
            "dinput8;"
            "winmm;"
            "wsock32"
        ">"
        "$<$<CONFIG:Release>:"
            "dinput8;"
            "winmm;"
            "wsock32"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "vgui_controls;"
            "dinput8;"
            "winmm;"
            "wsock32"
        ">"
        "$<$<CONFIG:Release>:"
            "dinput8;"
            "winmm;"
            "wsock32"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../dx8sdk/lib"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../dx8sdk/lib"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../dx8sdk/lib"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../dx8sdk/lib"
        ">"
    )
endif()

