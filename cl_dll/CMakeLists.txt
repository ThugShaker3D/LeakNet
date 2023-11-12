set(PROJECT_NAME client_hl2)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/con_nprint.h"
    "../engine/cl_ents_parse.h"
    "../game_shared/ai_activity.h"
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/bone_setup.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.h"
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/hl_movedata.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/interval.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/npcevent.h"
    "../game_shared/physics_shared.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sheetsimulator.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/sprite.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/touchlink.h"
    "../game_shared/util_shared.h"
    "../game_shared/vgui_defaultinputsignal.h"
    "../game_shared/voice_banmgr.h"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/voice_status.h"
    "../game_shared/vphysics_sound.h"
    "../game_shared/weapon_parse.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bsptreedata.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cdll_int.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_command.h"
    "../public/client_textmessage.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/collisionutils.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/coordsize.h"
    "../public/crtmemdebug.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/edict.h"
    "../public/engine/IClientLeafSystem.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/ishadowmgr.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivdebugoverlay.h"
    "../public/engine/ivmodelinfo.h"
    "../public/engine/ivmodelrender.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gamebspfile.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/icliententitylist.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientthinkable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/iefx.h"
    "../public/ienginevgui.h"
    "../public/igamemovement.h"
    "../public/IGameUIFuncs.h"
    "../public/ihandleentity.h"
    "../public/imageloader.h"
    "../public/inetgraph.h"
    "../public/inetworkstringtableclient.h"
    "../public/interface.h"
    "../public/iprediction.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/istudiorender.h"
    "../public/ivguicenterprint.h"
    "../public/ivrenderview.h"
    "../public/kbutton.h"
    "../public/keydefs.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/mem_fgets.h"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/mouthinfo.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.h"
    "../public/overlaytext.h"
    "../public/physdll.h"
    "../public/pixelwriter.h"
    "../public/plane.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/r_efx.h"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/s3_intrf.h"
    "../public/saverestoretypes.h"
    "../public/sentence.h"
    "../public/server_class.h"
    "../public/shake.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.h"
    "../public/smartptr.h"
    "../public/soundflags.h"
    "../public/soundinfo.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/studio.h"
    "../public/surfinfo.h"
    "../public/terrainmod.h"
    "../public/tgaloader.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/touchlist.h"
    "../public/usercmd.h"
    "../public/utlbidirectionalset.h"
    "../public/utlbuffer.h"
    "../public/utlfixedlinkedlist.h"
    "../public/utlfixedmemory.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlmultilist.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlsymbol.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vgui/Cursor.h"
    "../public/vgui/Dar.h"
    "../public/vgui/IClientPanel.h"
    "../public/vgui/IHTML.h"
    "../public/vgui/IImage.h"
    "../public/vgui/IInput.h"
    "../public/vgui/IInputInternal.h"
    "../public/vgui/ILocalize.h"
    "../public/vgui/IPanel.h"
    "../public/vgui/IScheme.h"
    "../public/vgui/ISurface.h"
    "../public/vgui/ISystem.h"
    "../public/vgui/IVGui.h"
    "../public/vgui/KeyCode.h"
    "../public/vgui/MessageMap.h"
    "../public/vgui/MouseCode.h"
    "../public/vgui/VGUI.h"
    "../public/vgui_controls/AnimationController.h"
    "../public/vgui_controls/Button.h"
    "../public/vgui_controls/Controls.h"
    "../public/vgui_controls/EditablePanel.h"
    "../public/vgui_controls/FocusNavGroup.h"
    "../public/vgui_controls/Image.h"
    "../public/vgui_controls/Label.h"
    "../public/vgui_controls/Panel.h"
    "../public/vgui_controls/PanelAnimationVar.h"
    "../public/vgui_controls/PanelListPanel.h"
    "../public/vgui_controls/PHandle.h"
    "../public/vgui_controls/RichText.h"
    "../public/vgui_controls/ScrollBar.h"
    "../public/vgui_controls/TextEntry.h"
    "../public/vgui_controls/TextImage.h"
    "../public/vgui_controls/TreeView.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/view_shared.h"
    "../public/vmatrix.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "../public/worldsize.h"
    "animationlayer.h"
    "baseanimatedtextureproxy.h"
    "beamdraw.h"
    "c_ai_basenpc.h"
    "c_baseanimating.h"
    "c_baseanimatingoverlay.h"
    "c_basecombatcharacter.h"
    "c_basecombatweapon.h"
    "c_basedoor.h"
    "c_baseentity.h"
    "c_baseflex.h"
    "c_basenetworkable.h"
    "c_baseplayer.h"
    "c_basetempentity.h"
    "c_baseviewmodel.h"
    "c_clientstats.h"
    "c_func_dust.h"
    "c_gib.h"
    "c_impact_effects.h"
    "c_physbox.h"
    "c_playerlocaldata.h"
    "c_playerresource.h"
    "c_prop_vehicle.h"
    "c_recipientfilter.h"
    "c_rope.h"
    "c_smoke_trail.h"
    "c_soundscape.h"
    "c_splash.h"
    "c_sprite.h"
    "c_te_basebeam.h"
    "c_te_effect_dispatch.h"
    "c_te_legacytempents.h"
    "c_te_particlesystem.h"
    "c_team.h"
    "c_terrainmodmgr.h"
    "c_tracer.h"
    "c_weapon__stubs.h"
    "c_world.h"
    "cbase.h"
    "cdll_client_int.h"
    "cdll_convar.h"
    "cdll_util.h"
    "cl_animevent.h"
    "client_thinklist.h"
    "clienteffectprecachesystem.h"
    "cliententitylist.h"
    "clientleafsystem.h"
    "clientmode.h"
    "clientmode_shared.h"
    "clientsideeffects.h"
    "detailobjectsystem.h"
    "enginesprite.h"
    "fontabc.h"
    "fx.h"
    "fx_blood.h"
    "fx_discreetline.h"
    "fx_envelope.h"
    "fx_fleck.h"
    "fx_impact.h"
    "fx_line.h"
    "fx_quad.h"
    "fx_sparks.h"
    "fx_staticline.h"
    "history_resource.h"
    "hud.h"
    "hud_chat.h"
    "hud_element_helper.h"
    "hud_macros.h"
    "hudelement.h"
    "hudtexturehandle.h"
    "iclassmap.h"
    "icliententityinternal.h"
    "iclientmode.h"
    "iclientvehicle.h"
    "iconnectmsg.h"
    "iconsole.h"
    "idebugoverlaypanel.h"
    "idownloadslider.h"
    "ifpspanel.h"
    "iinput.h"
    "iloadingdisc.h"
    "imessagechars.h"
    "in_main.h"
    "inetgraphpanel.h"
    "initializer.h"
    "input.h"
    "interpolatedvar.h"
    "iprofiling.h"
    "itextmessage.h"
    "ivieweffects.h"
    "iviewrender.h"
    "iviewrender_beams.h"
    "ivmodemanager.h"
    "mat_stub.h"
    "menu.h"
    "movehelper_client.h"
    "networkstringtable_clientdll.h"
    "parsemsg.h"
    "particle_prototype.h"
    "particle_simple3d.h"
    "particle_util.h"
    "particledraw.h"
    "particlemgr.h"
    "particles_ez.h"
    "particles_simple.h"
    "particlesphererenderer.h"
    "physics.h"
    "prediction.h"
    "prediction_private.h"
    "ragdoll.h"
    "rendertexture.h"
    "simple_keys.h"
    "smoke_fog_overlay.h"
    "splinepatch.h"
    "TeamBitmapImage.h"
    "tempent.h"
    "text_message.h"
    "tf2_hud/vgui_healthbar.h"
    "toggletextureproxy.h"
    "vgui_basepanel.h"
    "vgui_bitmapimage.h"
    "vgui_bitmappanel.h"
    "vgui_BudgetBarGraphPanel.h"
    "vgui_BudgetHistoryPanel.h"
    "vgui_BudgetPanel.h"
    "vgui_entityimagepanel.h"
    "vgui_entitypanel.h"
    "vgui_grid.h"
    "vgui_helpers.h"
    "vgui_imagehealthpanel.h"
    "vgui_int.h"
    "vgui_scorepanel.h"
    "vguicenterprint.h"
    "view.h"
    "view_scene.h"
    "ViewConeImage.h"
    "viewrender.h"
    "weapon_selection.h"
    "weapons_resource.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ammodef.cpp"
    "../game_shared/animation.cpp"
    "../game_shared/animation.h"
    "../game_shared/basecombatcharacter_shared.cpp"
    "../game_shared/basecombatweapon_shared.cpp"
    "../game_shared/baseentity_shared.cpp"
    "../game_shared/baseentity_shared.h"
    "../game_shared/basegrenade_shared.cpp"
    "../game_shared/basegrenade_shared.h"
    "../game_shared/baseparticleentity.cpp"
    "../game_shared/baseparticleentity.h"
    "../game_shared/baseplayer_shared.cpp"
    "../game_shared/baseplayer_shared.h"
    "../game_shared/baseviewmodel_shared.cpp"
    "../game_shared/baseviewmodel_shared.h"
    "../game_shared/beam_shared.cpp"
    "../game_shared/beam_shared.h"
    "../game_shared/bone_setup.cpp"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/mapdata_shared.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/predictioncopy.cpp"
    "../game_shared/predictioncopy.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/soundenvelope.h"
    "../game_shared/sprite.cpp"
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/takedamageinfo.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/tf2/weapon_objectselection.h"
    "../game_shared/usermessages.cpp"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_banmgr.cpp"
    "../game_shared/voice_status.cpp"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/client_class.cpp"
    "../public/collisionutils.cpp"
    "../public/convar.cpp"
    "../public/crtmemdebug.cpp"
    "../public/dt_recv.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/measure_section.cpp"
    "../public/mem_fgets.cpp"
    "../public/mempool.cpp"
    "../public/networkvar.cpp"
    "../public/rope_physics.cpp"
    "../public/sentence.cpp"
    "../public/simple_physics.cpp"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/tgaloader.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utldict.h"
    "../public/utlsymbol.cpp"
    "../public/vallocator.cpp"
    "../public/vmatrix.cpp"
    "alphamaterialproxy.cpp"
    "animatedentitytextureproxy.cpp"
    "animatedtextureproxy.cpp"
    "baseanimatedtextureproxy.cpp"
    "beamdraw.cpp"
    "c_ai_basehumanoid.cpp"
    "c_ai_basenpc.cpp"
    "c_baseanimating.cpp"
    "c_baseanimatingoverlay.cpp"
    "c_basecombatcharacter.cpp"
    "c_basecombatweapon.cpp"
    "c_basedoor.cpp"
    "c_baseentity.cpp"
    "c_baseflex.cpp"
    "c_basenetworkable.cpp"
    "c_baseplayer.cpp"
    "c_baseviewmodel.cpp"
    "c_breakableprop.cpp"
    "c_breakableprop.h"
    "c_clientstats.cpp"
    "c_dynamiclight.cpp"
    "c_env_screenoverlay.cpp"
    "c_fire_smoke.cpp"
    "c_func_areaportalwindow.cpp"
    "c_func_breakablesurf.cpp"
    "c_func_conveyor.cpp"
    "c_func_dust.cpp"
    "c_func_lod.cpp"
    "c_func_occluder.cpp"
    "c_func_smokevolume.cpp"
    "c_gib.cpp"
    "c_hairball.cpp"
    "c_lightglow.cpp"
    "c_physbox.cpp"
    "c_physicsprop.cpp"
    "c_physicsprop.h"
    "c_plasma.cpp"
    "c_playerresource.cpp"
    "c_props.cpp"
    "c_rope.cpp"
    "c_shadowcontrol.cpp"
    "c_soundscape.cpp"
    "c_sprite.cpp"
    "c_sun.cpp"
    "c_sun.h"
    "c_team.cpp"
    "c_terrainmodmgr.cpp"
    "c_test_proxytoggle.cpp"
    "c_user_message_register.cpp"
    "c_user_message_register.h"
    "c_vguiscreen.cpp"
    "c_vguiscreen.h"
    "c_world.cpp"
    "camomaterialproxy.cpp"
    "cdll_client_int.cpp"
    "cdll_util.cpp"
    "classmap.cpp"
    "client_thinklist.cpp"
    "clienteffectprecachesystem.cpp"
    "cliententitylist.cpp"
    "clientleafsystem.cpp"
    "clientmode_shared.cpp"
    "clientshadowmgr.cpp"
    "clientsideeffects.cpp"
    "clientsideeffects_test.cpp"
    "detailobjectsystem.cpp"
    "dummyproxy.cpp"
    "EffectsClient.cpp"
    "functionproxy.cpp"
    "functionproxy.h"
    "fx_blood.cpp"
    "fx_cube.cpp"
    "fx_explosion.cpp"
    "fx_explosion.h"
    "fx_fleck.cpp"
    "fx_impact.cpp"
    "fx_quad.cpp"
    "fx_shelleject.cpp"
    "fx_staticline.cpp"
    "fx_tracer.cpp"
    "fx_water.cpp"
    "gametrace_client.cpp"
    "geiger.cpp"
    "glow_overlay.cpp"
    "glow_overlay.h"
    "history_resource.cpp"
    "hud.cpp"
    "hud_animationinfo.cpp"
    "hud_chat.cpp"
    "hud_closecaption.cpp"
    "hud_closecaption.h"
    "hud_crosshair.cpp"
    "hud_crosshair.h"
    "hud_element_helper.cpp"
    "hud_msg.cpp"
    "hud_numericdisplay.cpp"
    "hud_numericdisplay.h"
    "hud_pdump.cpp"
    "hud_pdump.h"
    "hud_redraw.cpp"
    "hud_vehicle.cpp"
    "hud_vehicle.h"
    "hud_weapon.cpp"
    "iclientshadowmgr.h"
    "in_camera.cpp"
    "in_joystick.cpp"
    "in_main.cpp"
    "in_mouse.cpp"
    "initializer.cpp"
    "lampbeamproxy.cpp"
    "lamphaloproxy.cpp"
    "mat_stub.cpp"
    "mathproxy.cpp"
    "matrixproxy.cpp"
    "menu.cpp"
    "message.cpp"
    "movehelper_client.cpp"
    "panelmetaclassmgr.cpp"
    "panelmetaclassmgr.h"
    "parsemsg.cpp"
    "particle_collision.cpp"
    "particle_collision.h"
    "particle_proxies.cpp"
    "particle_simple3d.cpp"
    "particlemgr.cpp"
    "particles_ez.cpp"
    "particles_simple.cpp"
    "physics.cpp"
    "physics_main_client.cpp"
    "prediction.cpp"
    "proxyentity.cpp"
    "proxyentity.h"
    "ProxyHealth.cpp"
    "proxyplayer.cpp"
    "proxypupil.cpp"
    "ragdoll.cpp"
    "ragdollexplosionenumerator.h"
    "recvproxy.cpp"
    "recvproxy.h"
    "rendertexture.cpp"
    "simple_keys.cpp"
    "splinepatch.cpp"
    "spritemodel.cpp"
    "text_message.cpp"
    "texturescrollmaterialproxy.cpp"
    "timematerialproxy.cpp"
    "toggletextureproxy.cpp"
    "train.cpp"
    "vgui_basepanel.cpp"
    "vgui_bitmapbutton.cpp"
    "vgui_bitmapbutton.h"
    "vgui_bitmapimage.cpp"
    "vgui_BudgetBarGraphPanel.cpp"
    "vgui_BudgetHistoryPanel.cpp"
    "vgui_BudgetPanel.cpp"
    "vgui_centerstringpanel.cpp"
    "vgui_connectmessagepanel.cpp"
    "vgui_consolepanel.cpp"
    "vgui_debugoverlaypanel.cpp"
    "vgui_downloadsliderpanel.cpp"
    "vgui_fpspanel.cpp"
    "vgui_game_viewport.cpp"
    "vgui_grid.cpp"
    "vgui_int.cpp"
    "vgui_loadingdiscpanel.cpp"
    "vgui_measuretimepanel.cpp"
    "vgui_messagechars.cpp"
    "vgui_netgraphpanel.cpp"
    "vgui_scorepanel.cpp"
    "vgui_textmessagepanel.cpp"
    "vgui_VProfGraphPanel.cpp"
    "vgui_vprofpanel.cpp"
    "vgui_vprofpanel.h"
    "view.cpp"
    "view_beams.cpp"
    "view_effects.cpp"
    "view_scene.cpp"
    "ViewConeImage.cpp"
    "warp_overlay.cpp"
    "weapon_selection.cpp"
    "weapons_resource.cpp"
    "WorldDimsProxy.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL2_DLL
    "../game_shared/hl2/basehlcombatweapon_shared.cpp"
    "../game_shared/hl2/hl2_gamerules.cpp"
    "../game_shared/hl2/hl2_gamerules.h"
    "../game_shared/hl2/hl2_usermessages.cpp"
    "../game_shared/hl2_shareddefs.h"
    "../game_shared/hl_gamemovement.cpp"
    "death.cpp"
    "hl2_dll/c_vehicle_jeep.cpp"
    "hl2_dll/fx_hl2_impacts.cpp"
    "hl2_dll/hud_damageindicator.cpp"
    "hl2_hud/c_antlion_dust.cpp"
    "hl2_hud/c_ar2_explosion.cpp"
    "hl2_hud/c_assassin_smoke.cpp"
    "hl2_hud/c_barnacle.cpp"
    "hl2_hud/c_barney.cpp"
    "hl2_hud/c_basehelicopter.cpp"
    "hl2_hud/c_basehelicopter.h"
    "hl2_hud/c_basehlcombatweapon.cpp"
    "hl2_hud/c_basehlcombatweapon.h"
    "hl2_hud/c_basehlplayer.cpp"
    "hl2_hud/c_basehlplayer.h"
    "hl2_hud/c_combineguard.cpp"
    "hl2_hud/c_corpse.cpp"
    "hl2_hud/c_corpse.h"
    "hl2_hud/c_energy_wave.cpp"
    "hl2_hud/c_extinguisher.cpp"
    "hl2_hud/C_Func_Monitor.cpp"
    "hl2_hud/c_hl2_playerlocaldata.cpp"
    "hl2_hud/c_hl2_playerlocaldata.h"
    "hl2_hud/c_npc_combinegunship.cpp"
    "hl2_hud/c_npc_hydra.cpp"
    "hl2_hud/c_npc_manhack.cpp"
    "hl2_hud/c_particle_storm.cpp"
    "hl2_hud/c_particle_storm.h"
    "hl2_hud/c_plasma_beam_node.cpp"
    "hl2_hud/C_Point_Camera.cpp"
    "hl2_hud/C_Point_Camera.h"
    "hl2_hud/c_rotorwash.cpp"
    "hl2_hud/c_spotlight_end.cpp"
    "hl2_hud/c_strider.cpp"
    "hl2_hud/c_te_concussiveexplosion.cpp"
    "hl2_hud/c_te_flare.cpp"
    "hl2_hud/c_vehicle_crane.cpp"
    "hl2_hud/C_WaterLODControl.cpp"
    "hl2_hud/c_weapon__stubs_hl2.cpp"
    "hl2_hud/c_weapon_gravitygun.cpp"
    "hl2_hud/c_weapon_sticklauncher.cpp"
    "hl2_hud/clientmode_hlnormal.cpp"
    "hl2_hud/clientmode_hlnormal.h"
    "hl2_hud/energy_wave_effect.cpp"
    "hl2_hud/energy_wave_effect.h"
    "hl2_hud/fx_antlion.cpp"
    "hl2_hud/fx_bugbait.cpp"
    "hl2_hud/fx_hl2_tracers.cpp"
    "hl2_hud/hl2_clientmode.cpp"
    "hl2_hud/hl_in_main.cpp"
    "hl2_hud/hl_prediction.cpp"
    "hl2_hud/hud_ammo.cpp"
    "hl2_hud/hud_battery.cpp"
    "hl2_hud/hud_blood.cpp"
    "hl2_hud/hud_flashlight.cpp"
    "hl2_hud/hud_health.cpp"
    "hl2_hud/hud_quickinfo.cpp"
    "hl2_hud/hud_suitpower.cpp"
    "hl2_hud/hud_suitpower.h"
    "hl2_hud/hud_weaponselection.cpp"
    "hl2_hud/hud_zoom.cpp"
    "hl2_hud/shieldproxy.cpp"
    "hl2_hud/vgui_rootpanel_hl2.cpp"
    "hl2_hud/WaterLODMaterialProxy.cpp"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/tf2/weapon_shield.h"
    "tf2_hud/c_baseobject.h"
    "tf2_hud/c_hint_events.h"
    "tf2_hud/c_vehicle_teleport_station.h"
    "tf2_hud/c_walker_base.h"
    "tf2_hud/c_walker_ministrider.h"
    "tf2_hud/c_walker_strider.h"
    "tf2_hud/clientmode_commander.h"
    "tf2_hud/commanderoverlay.h"
    "tf2_hud/ground_line.h"
    "tf2_hud/hintitembase.h"
    "tf2_hud/mapdata.h"
    "tf2_hud/maxplayers.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Movement
    "../game_shared/tf2/tf_gamemovement_sapper.h"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__Temporary_Entities
    "c_basetempentity.cpp"
    "c_effects.cpp"
    "c_impact_effects.cpp"
    "c_movie_explosion.cpp"
    "c_particle_fire.cpp"
    "c_particle_smokegrenade.cpp"
    "c_prop_vehicle.cpp"
    "c_recipientfilter.cpp"
    "c_smoke_trail.cpp"
    "c_smokestack.cpp"
    "c_splash.cpp"
    "c_steamjet.cpp"
    "c_te.cpp"
    "c_te_armorricochet.cpp"
    "c_te_basebeam.cpp"
    "c_te_beamentpoint.cpp"
    "c_te_beaments.cpp"
    "c_te_beamlaser.cpp"
    "c_te_beampoints.cpp"
    "c_te_beamring.cpp"
    "c_te_beamringpoint.cpp"
    "c_te_beamspline.cpp"
    "c_te_bloodsprite.cpp"
    "c_te_bloodstream.cpp"
    "c_te_breakmodel.cpp"
    "c_te_bspdecal.cpp"
    "c_te_bubbles.cpp"
    "c_te_bubbletrail.cpp"
    "c_te_decal.cpp"
    "c_te_dynamiclight.cpp"
    "c_te_effect_dispatch.cpp"
    "c_te_energysplash.cpp"
    "c_te_explosion.cpp"
    "c_te_fizz.cpp"
    "c_te_fogripple.cpp"
    "c_te_footprint.cpp"
    "c_te_glassshatter.cpp"
    "c_te_glowsprite.cpp"
    "c_te_impact.cpp"
    "c_te_killplayerattachments.cpp"
    "c_te_largefunnel.cpp"
    "c_te_legacytempents.cpp"
    "c_te_muzzleflash.cpp"
    "c_te_particlesystem.cpp"
    "c_te_playerdecal.cpp"
    "c_te_showline.cpp"
    "c_te_smoke.cpp"
    "c_te_sparks.cpp"
    "c_te_sprite.cpp"
    "c_te_spritespray.cpp"
    "c_te_textmessage.cpp"
    "c_te_worlddecal.cpp"
    "c_testtraceline.cpp"
    "c_tracer.cpp"
    "fx.cpp"
    "fx_discreetline.cpp"
    "fx_envelope.cpp"
    "fx_line.cpp"
    "fx_sparks.cpp"
    "particlesphererenderer.cpp"
    "smoke_fog_overlay.cpp"
)
source_group("Source Files\\Temporary Entities" FILES ${Source_Files__Temporary_Entities})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__Temporary_Entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Clients")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "client"
        TARGET_NAME_RELEASE  "client"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL2_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL2_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL2_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL2_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "client"
        ARCHIVE_OUTPUT_NAME_RELEASE  "client"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud/elements;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud/elements;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "HL2_CLIENT_DLL;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "HL2_CLIENT_DLL;"
            "NDEBUG;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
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
            ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /W4;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/rope_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/sheetsimulator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/bitbuf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/checksum_crc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/client_class.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/convar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/crtmemdebug.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/dt_recv.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/measure_section.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mempool.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mem_fgets.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/networkvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/sentence.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/stringregistry.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/tier0/memoverride.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/vallocator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(hl2_hud/hud_flashlight.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_joystick.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_mouse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(rendertexture.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT ".\\..\\..\\hl2\\bin\\client.dll;.\\..\\..\\hl2\\bin\\client.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist .\\..\\..\\hl2\\bin\\client.dll attrib -r .\\..\\..\\hl2\\bin\\client.dll
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\hl2\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\client.pdb"
        COMMAND  $<CONFIG:Release> if exist .\\..\\..\\hl2\\bin\\client.dll attrib -r .\\..\\..\\hl2\\bin\\client.dll
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\hl2\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\client.pdb"
        COMMENT "Copying to hl2\\bin"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    game_controls
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
    )
endif()



























set(PROJECT_NAME client_hl1)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/con_nprint.h"
    "../engine/cl_ents_parse.h"
    "../game_shared/ai_activity.h"
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/bone_setup.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.h"
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/hl_movedata.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/interval.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/npcevent.h"
    "../game_shared/physics_shared.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sheetsimulator.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/sprite.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/touchlink.h"
    "../game_shared/util_shared.h"
    "../game_shared/vgui_defaultinputsignal.h"
    "../game_shared/voice_banmgr.h"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/voice_status.h"
    "../game_shared/vphysics_sound.h"
    "../game_shared/weapon_parse.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bsptreedata.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cdll_int.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_command.h"
    "../public/client_textmessage.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/collisionutils.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/coordsize.h"
    "../public/crtmemdebug.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/edict.h"
    "../public/engine/IClientLeafSystem.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/ishadowmgr.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivdebugoverlay.h"
    "../public/engine/ivmodelinfo.h"
    "../public/engine/ivmodelrender.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gamebspfile.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/icliententitylist.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientthinkable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/iefx.h"
    "../public/ienginevgui.h"
    "../public/igamemovement.h"
    "../public/IGameUIFuncs.h"
    "../public/ihandleentity.h"
    "../public/imageloader.h"
    "../public/inetgraph.h"
    "../public/inetworkstringtableclient.h"
    "../public/interface.h"
    "../public/iprediction.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/istudiorender.h"
    "../public/ivguicenterprint.h"
    "../public/ivrenderview.h"
    "../public/kbutton.h"
    "../public/keydefs.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/mem_fgets.h"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/mouthinfo.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.h"
    "../public/overlaytext.h"
    "../public/physdll.h"
    "../public/pixelwriter.h"
    "../public/plane.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/r_efx.h"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/s3_intrf.h"
    "../public/saverestoretypes.h"
    "../public/sentence.h"
    "../public/server_class.h"
    "../public/shake.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.h"
    "../public/smartptr.h"
    "../public/soundflags.h"
    "../public/soundinfo.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/studio.h"
    "../public/surfinfo.h"
    "../public/terrainmod.h"
    "../public/tgaloader.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/touchlist.h"
    "../public/usercmd.h"
    "../public/utlbidirectionalset.h"
    "../public/utlbuffer.h"
    "../public/utlfixedlinkedlist.h"
    "../public/utlfixedmemory.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlmultilist.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlsymbol.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vgui/Cursor.h"
    "../public/vgui/Dar.h"
    "../public/vgui/IClientPanel.h"
    "../public/vgui/IHTML.h"
    "../public/vgui/IImage.h"
    "../public/vgui/IInput.h"
    "../public/vgui/IInputInternal.h"
    "../public/vgui/ILocalize.h"
    "../public/vgui/IPanel.h"
    "../public/vgui/IScheme.h"
    "../public/vgui/ISurface.h"
    "../public/vgui/ISystem.h"
    "../public/vgui/IVGui.h"
    "../public/vgui/KeyCode.h"
    "../public/vgui/MessageMap.h"
    "../public/vgui/MouseCode.h"
    "../public/vgui/VGUI.h"
    "../public/vgui_controls/AnimationController.h"
    "../public/vgui_controls/Button.h"
    "../public/vgui_controls/Controls.h"
    "../public/vgui_controls/EditablePanel.h"
    "../public/vgui_controls/FocusNavGroup.h"
    "../public/vgui_controls/Image.h"
    "../public/vgui_controls/Label.h"
    "../public/vgui_controls/Panel.h"
    "../public/vgui_controls/PanelAnimationVar.h"
    "../public/vgui_controls/PanelListPanel.h"
    "../public/vgui_controls/PHandle.h"
    "../public/vgui_controls/RichText.h"
    "../public/vgui_controls/ScrollBar.h"
    "../public/vgui_controls/TextEntry.h"
    "../public/vgui_controls/TextImage.h"
    "../public/vgui_controls/TreeView.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/view_shared.h"
    "../public/vmatrix.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "../public/worldsize.h"
    "animationlayer.h"
    "baseanimatedtextureproxy.h"
    "beamdraw.h"
    "c_ai_basenpc.h"
    "c_baseanimating.h"
    "c_baseanimatingoverlay.h"
    "c_basecombatcharacter.h"
    "c_basecombatweapon.h"
    "c_basedoor.h"
    "c_baseentity.h"
    "c_baseflex.h"
    "c_basenetworkable.h"
    "c_baseplayer.h"
    "c_basetempentity.h"
    "c_baseviewmodel.h"
    "c_clientstats.h"
    "c_func_dust.h"
    "c_gib.h"
    "c_impact_effects.h"
    "c_physbox.h"
    "c_playerlocaldata.h"
    "c_playerresource.h"
    "c_prop_vehicle.h"
    "c_recipientfilter.h"
    "c_rope.h"
    "c_smoke_trail.h"
    "c_soundscape.h"
    "c_splash.h"
    "c_sprite.h"
    "c_te_basebeam.h"
    "c_te_effect_dispatch.h"
    "c_te_legacytempents.h"
    "c_te_particlesystem.h"
    "c_team.h"
    "c_terrainmodmgr.h"
    "c_tracer.h"
    "c_weapon__stubs.h"
    "c_world.h"
    "cbase.h"
    "cdll_client_int.h"
    "cdll_convar.h"
    "cdll_util.h"
    "cl_animevent.h"
    "client_thinklist.h"
    "clienteffectprecachesystem.h"
    "cliententitylist.h"
    "clientleafsystem.h"
    "clientmode.h"
    "clientmode_shared.h"
    "clientsideeffects.h"
    "detailobjectsystem.h"
    "enginesprite.h"
    "fontabc.h"
    "fx.h"
    "fx_blood.h"
    "fx_discreetline.h"
    "fx_envelope.h"
    "fx_fleck.h"
    "fx_impact.h"
    "fx_line.h"
    "fx_quad.h"
    "fx_sparks.h"
    "fx_staticline.h"
    "history_resource.h"
    "hud.h"
    "hud_chat.h"
    "hud_element_helper.h"
    "hud_macros.h"
    "hudelement.h"
    "hudtexturehandle.h"
    "iclassmap.h"
    "icliententityinternal.h"
    "iclientmode.h"
    "iclientvehicle.h"
    "iconnectmsg.h"
    "iconsole.h"
    "idebugoverlaypanel.h"
    "idownloadslider.h"
    "ifpspanel.h"
    "iinput.h"
    "iloadingdisc.h"
    "imessagechars.h"
    "in_main.h"
    "inetgraphpanel.h"
    "initializer.h"
    "input.h"
    "interpolatedvar.h"
    "iprofiling.h"
    "itextmessage.h"
    "ivieweffects.h"
    "iviewrender.h"
    "iviewrender_beams.h"
    "ivmodemanager.h"
    "mat_stub.h"
    "menu.h"
    "movehelper_client.h"
    "networkstringtable_clientdll.h"
    "parsemsg.h"
    "particle_prototype.h"
    "particle_simple3d.h"
    "particle_util.h"
    "particledraw.h"
    "particlemgr.h"
    "particles_ez.h"
    "particles_simple.h"
    "particlesphererenderer.h"
    "physics.h"
    "prediction.h"
    "prediction_private.h"
    "ragdoll.h"
    "rendertexture.h"
    "simple_keys.h"
    "smoke_fog_overlay.h"
    "splinepatch.h"
    "TeamBitmapImage.h"
    "tempent.h"
    "text_message.h"
    "tf2_hud/vgui_healthbar.h"
    "toggletextureproxy.h"
    "vgui_basepanel.h"
    "vgui_bitmapimage.h"
    "vgui_bitmappanel.h"
    "vgui_BudgetBarGraphPanel.h"
    "vgui_BudgetHistoryPanel.h"
    "vgui_BudgetPanel.h"
    "vgui_entityimagepanel.h"
    "vgui_entitypanel.h"
    "vgui_grid.h"
    "vgui_helpers.h"
    "vgui_imagehealthpanel.h"
    "vgui_int.h"
    "vgui_scorepanel.h"
    "vguicenterprint.h"
    "view.h"
    "view_scene.h"
    "ViewConeImage.h"
    "viewrender.h"
    "weapon_selection.h"
    "weapons_resource.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ammodef.cpp"
    "../game_shared/animation.cpp"
    "../game_shared/animation.h"
    "../game_shared/basecombatcharacter_shared.cpp"
    "../game_shared/basecombatweapon_shared.cpp"
    "../game_shared/baseentity_shared.cpp"
    "../game_shared/baseentity_shared.h"
    "../game_shared/basegrenade_shared.cpp"
    "../game_shared/basegrenade_shared.h"
    "../game_shared/baseparticleentity.cpp"
    "../game_shared/baseparticleentity.h"
    "../game_shared/baseplayer_shared.cpp"
    "../game_shared/baseplayer_shared.h"
    "../game_shared/baseviewmodel_shared.cpp"
    "../game_shared/baseviewmodel_shared.h"
    "../game_shared/beam_shared.cpp"
    "../game_shared/beam_shared.h"
    "../game_shared/bone_setup.cpp"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/mapdata_shared.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/predictioncopy.cpp"
    "../game_shared/predictioncopy.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/soundenvelope.h"
    "../game_shared/sprite.cpp"
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/takedamageinfo.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/tf2/weapon_objectselection.h"
    "../game_shared/usermessages.cpp"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_banmgr.cpp"
    "../game_shared/voice_status.cpp"
    "../game_shared/weapon_parse.cpp"
#    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/client_class.cpp"
    "../public/collisionutils.cpp"
    "../public/convar.cpp"
    "../public/crtmemdebug.cpp"
    "../public/dt_recv.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/measure_section.cpp"
    "../public/mem_fgets.cpp"
    "../public/mempool.cpp"
    "../public/networkvar.cpp"
    "../public/rope_physics.cpp"
    "../public/sentence.cpp"
    "../public/simple_physics.cpp"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/tgaloader.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utldict.h"
    "../public/utlsymbol.cpp"
    "../public/vallocator.cpp"
    "../public/vmatrix.cpp"
    "alphamaterialproxy.cpp"
    "animatedentitytextureproxy.cpp"
    "animatedtextureproxy.cpp"
    "baseanimatedtextureproxy.cpp"
    "beamdraw.cpp"
    "c_ai_basehumanoid.cpp"
    "c_ai_basenpc.cpp"
    "c_baseanimating.cpp"
    "c_baseanimatingoverlay.cpp"
    "c_basecombatcharacter.cpp"
    "c_basecombatweapon.cpp"
    "c_basedoor.cpp"
    "c_baseentity.cpp"
    "c_baseflex.cpp"
    "c_basenetworkable.cpp"
    "c_baseplayer.cpp"
    "c_baseviewmodel.cpp"
    "c_breakableprop.cpp"
    "c_breakableprop.h"
    "c_clientstats.cpp"
    "c_dynamiclight.cpp"
    "c_env_screenoverlay.cpp"
    "c_fire_smoke.cpp"
    "c_func_areaportalwindow.cpp"
    "c_func_breakablesurf.cpp"
    "c_func_conveyor.cpp"
    "c_func_dust.cpp"
    "c_func_lod.cpp"
    "c_func_occluder.cpp"
    "c_func_smokevolume.cpp"
    "c_gib.cpp"
    "c_hairball.cpp"
    "c_lightglow.cpp"
    "c_physbox.cpp"
    "c_physicsprop.cpp"
    "c_physicsprop.h"
    "c_plasma.cpp"
    "c_playerresource.cpp"
    "c_props.cpp"
    "c_rope.cpp"
    "c_shadowcontrol.cpp"
    "c_soundscape.cpp"
    "c_sprite.cpp"
    "c_sun.cpp"
    "c_sun.h"
    "c_team.cpp"
    "c_terrainmodmgr.cpp"
    "c_test_proxytoggle.cpp"
    "c_user_message_register.cpp"
    "c_user_message_register.h"
    "c_vguiscreen.cpp"
    "c_vguiscreen.h"
    "c_world.cpp"
    "camomaterialproxy.cpp"
    "cdll_client_int.cpp"
    "cdll_util.cpp"
    "classmap.cpp"
    "client_thinklist.cpp"
    "clienteffectprecachesystem.cpp"
    "cliententitylist.cpp"
    "clientleafsystem.cpp"
    "clientmode_shared.cpp"
    "clientshadowmgr.cpp"
    "clientsideeffects.cpp"
    "clientsideeffects_test.cpp"
    "detailobjectsystem.cpp"
    "dummyproxy.cpp"
    "EffectsClient.cpp"
    "functionproxy.cpp"
    "functionproxy.h"
    "fx_blood.cpp"
    "fx_cube.cpp"
    "fx_explosion.cpp"
    "fx_explosion.h"
    "fx_fleck.cpp"
    "fx_impact.cpp"
    "fx_quad.cpp"
    "fx_shelleject.cpp"
    "fx_staticline.cpp"
    "fx_tracer.cpp"
    "fx_water.cpp"
    "gametrace_client.cpp"
    "geiger.cpp"
    "glow_overlay.cpp"
    "glow_overlay.h"
    "history_resource.cpp"
    "hud.cpp"
    "hud_animationinfo.cpp"
    "hud_chat.cpp"
    "hud_closecaption.cpp"
    "hud_closecaption.h"
    "hud_crosshair.cpp"
    "hud_crosshair.h"
    "hud_element_helper.cpp"
    "hud_msg.cpp"
#    "hud_numericdisplay.cpp"
    "hud_pdump.cpp"
    "hud_pdump.h"
    "hud_redraw.cpp"
    "hud_vehicle.cpp"
    "hud_vehicle.h"
    "hud_weapon.cpp"
    "iclientshadowmgr.h"
    "in_camera.cpp"
    "in_joystick.cpp"
    "in_main.cpp"
    "in_mouse.cpp"
    "initializer.cpp"
    "lampbeamproxy.cpp"
    "lamphaloproxy.cpp"
    "mat_stub.cpp"
    "mathproxy.cpp"
    "matrixproxy.cpp"
    "menu.cpp"
    "message.cpp"
    "movehelper_client.cpp"
    "panelmetaclassmgr.cpp"
    "panelmetaclassmgr.h"
    "parsemsg.cpp"
    "particle_collision.cpp"
    "particle_collision.h"
    "particle_proxies.cpp"
    "particle_simple3d.cpp"
    "particlemgr.cpp"
    "particles_ez.cpp"
    "particles_simple.cpp"
    "physics.cpp"
    "physics_main_client.cpp"
    "prediction.cpp"
    "proxyentity.cpp"
    "proxyentity.h"
    "ProxyHealth.cpp"
    "proxyplayer.cpp"
    "proxypupil.cpp"
    "ragdoll.cpp"
    "ragdollexplosionenumerator.h"
    "recvproxy.cpp"
    "recvproxy.h"
    "rendertexture.cpp"
    "simple_keys.cpp"
    "splinepatch.cpp"
    "spritemodel.cpp"
    "text_message.cpp"
    "texturescrollmaterialproxy.cpp"
    "timematerialproxy.cpp"
    "toggletextureproxy.cpp"
    "train.cpp"
    "vgui_basepanel.cpp"
    "vgui_bitmapbutton.cpp"
    "vgui_bitmapbutton.h"
    "vgui_bitmapimage.cpp"
    "vgui_BudgetBarGraphPanel.cpp"
    "vgui_BudgetHistoryPanel.cpp"
    "vgui_BudgetPanel.cpp"
    "vgui_centerstringpanel.cpp"
    "vgui_connectmessagepanel.cpp"
    "vgui_consolepanel.cpp"
    "vgui_debugoverlaypanel.cpp"
    "vgui_downloadsliderpanel.cpp"
    "vgui_fpspanel.cpp"
    "vgui_game_viewport.cpp"
    "vgui_grid.cpp"
    "vgui_int.cpp"
    "vgui_loadingdiscpanel.cpp"
    "vgui_measuretimepanel.cpp"
    "vgui_messagechars.cpp"
    "vgui_netgraphpanel.cpp"
    "vgui_scorepanel.cpp"
    "vgui_textmessagepanel.cpp"
    "vgui_VProfGraphPanel.cpp"
    "vgui_vprofpanel.cpp"
    "vgui_vprofpanel.h"
    "view.cpp"
    "view_beams.cpp"
    "view_effects.cpp"
    "view_scene.cpp"
    "ViewConeImage.cpp"
    "warp_overlay.cpp"
    "weapon_selection.cpp"
    "weapons_resource.cpp"
    "WorldDimsProxy.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL1_DLL
#    "../game_shared/hl1/hl1_basecombatweapon_shared.cpp"
#    "../game_shared/hl1/hl1_basecombatweapon_shared.h"
#    "../game_shared/hl1/hl1_gamemovement.cpp"
#    "../game_shared/hl1/hl1_gamemovement.h"
#    "../game_shared/hl1/hl1_gamerules.cpp"
#    "../game_shared/hl1/hl1_player_shared.h"
#    "../game_shared/hl1/hl1_usermessages.cpp"
#    "hl1/hl1_c_beamfollow.cpp"
#    "hl1/hl1_c_player.cpp"
#    "hl1/hl1_c_player.h"
#    "hl1/hl1_c_rpg_rocket.cpp"
#    "hl1/hl1_c_stickybolt.cpp"
#    "hl1/hl1_c_weapon__stubs.cpp"
#    "hl1/hl1_clientmode.cpp"
#    "hl1/hl1_fx_gibs.cpp"
#    "hl1/hl1_fx_impacts.cpp"
)
source_group("Source Files\\HL1 DLL" FILES ${Source_Files__HL1_DLL})

set(Source_Files__HL2_DLL
#    "../game_shared/hl2_shareddefs.h"
#    "death.cpp"
#    "hl2_dll/hud_damageindicator.cpp"
#    "hl2_hud/c_antlion_dust.cpp"
#    "hl2_hud/c_ar2_explosion.cpp"
#    "hl2_hud/c_assassin_smoke.cpp"
#    "hl2_hud/c_barnacle.cpp"
#    "hl2_hud/c_barney.cpp"
#    "hl2_hud/c_basehelicopter.cpp"
    "hl2_hud/c_basehelicopter.h"
    "hl2_hud/c_basehlcombatweapon.h"
#    "hl2_hud/c_combineguard.cpp"
#    "hl2_hud/c_corpse.cpp"
#    "hl2_hud/c_corpse.h"
#    "hl2_hud/c_energy_wave.cpp"
#    "hl2_hud/c_extinguisher.cpp"
#    "hl2_hud/C_Func_Monitor.cpp"
#    "hl2_hud/c_hl2_playerlocaldata.cpp"
#    "hl2_hud/c_hl2_playerlocaldata.h"
#    "hl2_hud/c_npc_hydra.cpp"
#    "hl2_hud/c_npc_manhack.cpp"
#    "hl2_hud/c_particle_storm.cpp"
#    "hl2_hud/c_particle_storm.h"
#    "hl2_hud/c_plasma_beam_node.cpp"
#    "hl2_hud/C_Point_Camera.cpp"
#    "hl2_hud/C_Point_Camera.h"
#    "hl2_hud/c_rotorwash.cpp"
#    "hl2_hud/c_spotlight_end.cpp"
#    "hl2_hud/c_strider.cpp"
#    "hl2_hud/c_te_concussiveexplosion.cpp"
#    "hl2_hud/c_te_flare.cpp"
#    "hl2_hud/C_WaterLODControl.cpp"
#    "hl2_hud/c_weapon_gravitygun.cpp"
#    "hl2_hud/clientmode_hlnormal.cpp"
    "hl2_hud/clientmode_hlnormal.h"
#    "hl2_hud/energy_wave_effect.cpp"
#    "hl2_hud/energy_wave_effect.h"
#    "hl2_hud/fx_antlion.cpp"
#    "hl2_hud/fx_bugbait.cpp"
#    "hl2_hud/hl_in_main.cpp"
#    "hl2_hud/hl_prediction.cpp"
#    "hl2_hud/hud_ammo.cpp"
#    "hl2_hud/hud_battery.cpp"
#    "hl2_hud/hud_flashlight.cpp"
#    "hl2_hud/hud_health.cpp"
#    "hl2_hud/hud_weaponselection.cpp"
#    "hl2_hud/shieldproxy.cpp"
#    "hl2_hud/vgui_rootpanel_hl2.cpp"
#    "hl2_hud/WaterLODMaterialProxy.cpp"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/tf2/weapon_shield.h"
    "tf2_hud/c_baseobject.h"
    "tf2_hud/c_hint_events.h"
    "tf2_hud/c_vehicle_teleport_station.h"
    "tf2_hud/c_walker_base.h"
    "tf2_hud/c_walker_ministrider.h"
    "tf2_hud/c_walker_strider.h"
    "tf2_hud/clientmode_commander.h"
    "tf2_hud/commanderoverlay.h"
    "tf2_hud/ground_line.h"
    "tf2_hud/hintitembase.h"
    "tf2_hud/mapdata.h"
    "tf2_hud/maxplayers.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Movement
    "../game_shared/tf2/tf_gamemovement_sapper.h"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__Temporary_Entities
    "c_basetempentity.cpp"
    "c_effects.cpp"
    "c_impact_effects.cpp"
    "c_movie_explosion.cpp"
    "c_particle_fire.cpp"
    "c_particle_smokegrenade.cpp"
    "c_prop_vehicle.cpp"
    "c_recipientfilter.cpp"
    "c_smoke_trail.cpp"
    "c_smokestack.cpp"
    "c_splash.cpp"
    "c_steamjet.cpp"
    "c_te.cpp"
    "c_te_armorricochet.cpp"
    "c_te_basebeam.cpp"
    "c_te_beamentpoint.cpp"
    "c_te_beaments.cpp"
    "c_te_beamlaser.cpp"
    "c_te_beampoints.cpp"
    "c_te_beamring.cpp"
    "c_te_beamringpoint.cpp"
    "c_te_beamspline.cpp"
    "c_te_bloodsprite.cpp"
    "c_te_bloodstream.cpp"
    "c_te_breakmodel.cpp"
    "c_te_bspdecal.cpp"
    "c_te_bubbles.cpp"
    "c_te_bubbletrail.cpp"
    "c_te_decal.cpp"
    "c_te_dynamiclight.cpp"
    "c_te_effect_dispatch.cpp"
    "c_te_energysplash.cpp"
    "c_te_explosion.cpp"
    "c_te_fizz.cpp"
    "c_te_fogripple.cpp"
    "c_te_footprint.cpp"
    "c_te_glassshatter.cpp"
    "c_te_glowsprite.cpp"
    "c_te_impact.cpp"
    "c_te_killplayerattachments.cpp"
    "c_te_largefunnel.cpp"
    "c_te_legacytempents.cpp"
    "c_te_muzzleflash.cpp"
    "c_te_particlesystem.cpp"
    "c_te_playerdecal.cpp"
    "c_te_showline.cpp"
    "c_te_smoke.cpp"
    "c_te_sparks.cpp"
    "c_te_sprite.cpp"
    "c_te_spritespray.cpp"
    "c_te_textmessage.cpp"
    "c_te_worlddecal.cpp"
    "c_testtraceline.cpp"
    "c_tracer.cpp"
    "fx.cpp"
    "fx_discreetline.cpp"
    "fx_envelope.cpp"
    "fx_line.cpp"
    "fx_sparks.cpp"
    "particlesphererenderer.cpp"
    "smoke_fog_overlay.cpp"
)
source_group("Source Files\\Temporary Entities" FILES ${Source_Files__Temporary_Entities})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL1_DLL}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__Temporary_Entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Clients")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "client"
        TARGET_NAME_RELEASE  "client"
        TARGET_NAME_TEMPLATE "client"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "client"
        TARGET_NAME_RELEASE  "client"
        TARGET_NAME_TEMPLATE "client_hl1"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL1_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL1_Release"
        OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL1_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_HL1_Release"
        ARCHIVE_OUTPUT_DIRECTORY_TEMPLATE "${CMAKE_CURRENT_SOURCE_DIR}/./Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "client"
        ARCHIVE_OUTPUT_NAME_RELEASE  "client"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "client"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "client"
        ARCHIVE_OUTPUT_NAME_RELEASE  "client"
        ARCHIVE_OUTPUT_NAME_TEMPLATE "client_hl1"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        MultiThreaded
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
            MultiThreaded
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
        "${CMAKE_CURRENT_SOURCE_DIR}/tf2_hud;"
        "${CMAKE_CURRENT_SOURCE_DIR}/.;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../statemachine;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/tf2"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl1_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud/elements;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl1;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl1_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_hud/elements;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl1;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2"
        ">"
        "$<$<CONFIG:Template>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike/VGUI;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/cstrike"
        ">"
        "${CMAKE_CURRENT_SOURCE_DIR}/.;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
        "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "TF2_CLIENT_DLL;"
        "NDEBUG;"
        "NO_STRING_T;"
        "CLIENT_DLL;"
        "_WINDOWS;"
        "VECTOR;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WIN32;"
        "PROTECTED_THINGS_ENABLE;"
        "_MBCS"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "HL1_CLIENT_DLL;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "HL1_CLIENT_DLL;"
            "NDEBUG;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Template>:"
            "NDEBUG;"
            "CSTRIKE_DLL"
        ">"
        "NO_STRING_T;"
        "CLIENT_DLL;"
        "_WINDOWS;"
        "VECTOR;"
        "strncpy=use_Q_strncpy_instead;"
        "_snprintf=use_Q_snprintf_instead;"
        "_WIN32;"
        "PROTECTED_THINGS_ENABLE;"
        "_MBCS"
    )
endif()

################################################################################
# Compile and link options
################################################################################
if(MSVC)
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_compile_options(${PROJECT_NAME} PRIVATE
            /O2;
            /Ob2;
            /GF;
            /Gy;
            /W4;
            ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
            /GR;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                /O2;
                /Ob2;
                /GF;
                /Gy;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            /W4;
            /GR;
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../game_shared/bone_setup.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../game_shared/rope_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../game_shared/sheetsimulator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/bitbuf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/checksum_crc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/client_class.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/collisionutils.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/convar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/crtmemdebug.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/dt_recv.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/imageloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/interface.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/mathlib.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/measure_section.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/mempool.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/mem_fgets.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/networkvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/rope_physics.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/sentence.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/simple_physics.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/stringregistry.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/tgaloader.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/tier0/memoverride.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/utlbuffer.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/vallocator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(../public/vmatrix.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(in_joystick.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(in_mouse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "/Y-"
        )
    endif()
    source_file_compile_options(rendertexture.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /NODEFAULTLIB:LIBCD;
            /NODEFAULTLIB:LIBCMT;
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:WINDOWS;
            /INCREMENTAL:NO
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
                /SAFESEH:NO;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
                /NODEFAULTLIB:LIBCD;
                /NODEFAULTLIB:libc;
                /SAFESEH:NO;
                /INCREMENTAL:NO
            >
            $<$<CONFIG:Template>:
                /NODEFAULTLIB:libcd.lib;
                /NODEFAULTLIB:LIBCD;
                /NODEFAULTLIB:LIBCMT;
                /NODEFAULTLIB:libcmtd.lib;
                /INCREMENTAL:NO
            >
            /NOLOGO;
            /DEBUG;
            /SUBSYSTEM:WINDOWS
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT ".\\..\\..\\cstrike\\bin\\client.dll;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist .\\..\\..\\tf2\\bin\\client.dll attrib -r .\\..\\..\\tf2\\bin\\client.dll
        COMMAND    $<CONFIG:Debug> copy ${OUTPUT_DIRECTORY}client.dll .\\..\\..\\tf2\\bin
        COMMAND    $<CONFIG:Debug> if exist ${OUTPUT_DIRECTORY}client.pdb copy ${OUTPUT_DIRECTORY}client.pdb .\\..\\..\\tf2\\bin\\client.pdb
        COMMAND  $<CONFIG:Release> if exist .\\..\\..\\tf2\\bin\\client.dll attrib -r .\\..\\..\\tf2\\bin\\client.dll
        COMMAND  $<CONFIG:Release> copy ${OUTPUT_DIRECTORY}client.dll .\\..\\..\\tf2\\bin
        COMMAND  $<CONFIG:Release> if exist ${OUTPUT_DIRECTORY}client.pdb copy ${OUTPUT_DIRECTORY}client.pdb .\\..\\..\\tf2\\bin\\client.pdb
        COMMAND $<CONFIG:Template> if exist .\\..\\..\\tf2\\bin\\client.dll attrib -r .\\..\\..\\tf2\\bin\\client.dll
        COMMAND $<CONFIG:Template> copy ${OUTPUT_DIRECTORY}client.dll .\\..\\..\\tf2\\bin
        COMMAND $<CONFIG:Template> if exist ${OUTPUT_DIRECTORY}client.pdb copy ${OUTPUT_DIRECTORY}client.pdb .\\..\\..\\tf2\\bin\\client.pdb
        COMMENT "Copying to cstrike\\bin"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT ".\\..\\..\\cstrike\\bin\\client.dll;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist .\\..\\..\\hl1\\bin\\client.dll attrib -r .\\..\\..\\hl1\\bin\\client.dll
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\hl1\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\client.pdb"
        COMMAND  $<CONFIG:Release> if exist .\\..\\..\\hl1\\bin\\client.dll attrib -r .\\..\\..\\hl1\\bin\\client.dll
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\hl1\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\client.pdb"
        COMMAND $<CONFIG:Template> if exist .\\..\\..\\cstrike\\bin\\client.dll attrib -r .\\..\\..\\cstrike\\bin\\client.dll
        COMMAND $<CONFIG:Template> copy ${OUTPUT_DIRECTORY}client.dll .\\..\\..\\cstrike\\bin
        COMMENT "Copying to cstrike\\bin"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    game_controls
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "winmm"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "winmm"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
    )
endif()



























set(PROJECT_NAME client_cstrike)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/con_nprint.h"
    "../engine/cl_ents_parse.h"
    "../game_shared/ai_activity.h"
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/bone_setup.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.h"
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/hl_movedata.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/interval.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/npcevent.h"
    "../game_shared/physics_shared.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sheetsimulator.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/sprite.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/touchlink.h"
    "../game_shared/util_shared.h"
    "../game_shared/vgui_defaultinputsignal.h"
    "../game_shared/voice_banmgr.h"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/voice_status.h"
    "../game_shared/vphysics_sound.h"
    "../game_shared/weapon_parse.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bsptreedata.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cdll_int.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_command.h"
    "../public/client_textmessage.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/collisionutils.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/coordsize.h"
    "../public/crtmemdebug.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/edict.h"
    "../public/engine/IClientLeafSystem.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/ishadowmgr.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivdebugoverlay.h"
    "../public/engine/ivmodelinfo.h"
    "../public/engine/ivmodelrender.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gamebspfile.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/icliententitylist.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientthinkable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/iefx.h"
    "../public/ienginevgui.h"
    "../public/igamemovement.h"
    "../public/IGameUIFuncs.h"
    "../public/ihandleentity.h"
    "../public/imageloader.h"
    "../public/inetgraph.h"
    "../public/inetworkstringtableclient.h"
    "../public/interface.h"
    "../public/iprediction.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/istudiorender.h"
    "../public/ivguicenterprint.h"
    "../public/ivrenderview.h"
    "../public/kbutton.h"
    "../public/keydefs.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/mem_fgets.h"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/mouthinfo.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.h"
    "../public/overlaytext.h"
    "../public/physdll.h"
    "../public/pixelwriter.h"
    "../public/plane.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/r_efx.h"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/s3_intrf.h"
    "../public/saverestoretypes.h"
    "../public/sentence.h"
    "../public/server_class.h"
    "../public/shake.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.h"
    "../public/smartptr.h"
    "../public/soundflags.h"
    "../public/soundinfo.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/studio.h"
    "../public/surfinfo.h"
    "../public/terrainmod.h"
    "../public/tgaloader.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/touchlist.h"
    "../public/usercmd.h"
    "../public/utlbidirectionalset.h"
    "../public/utlbuffer.h"
    "../public/utlfixedlinkedlist.h"
    "../public/utlfixedmemory.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlmultilist.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlsymbol.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vgui/Cursor.h"
    "../public/vgui/Dar.h"
    "../public/vgui/IClientPanel.h"
    "../public/vgui/IHTML.h"
    "../public/vgui/IImage.h"
    "../public/vgui/IInput.h"
    "../public/vgui/IInputInternal.h"
    "../public/vgui/ILocalize.h"
    "../public/vgui/IPanel.h"
    "../public/vgui/IScheme.h"
    "../public/vgui/ISurface.h"
    "../public/vgui/ISystem.h"
    "../public/vgui/IVGui.h"
    "../public/vgui/KeyCode.h"
    "../public/vgui/MessageMap.h"
    "../public/vgui/MouseCode.h"
    "../public/vgui/VGUI.h"
    "../public/vgui_controls/AnimationController.h"
    "../public/vgui_controls/Button.h"
    "../public/vgui_controls/Controls.h"
    "../public/vgui_controls/EditablePanel.h"
    "../public/vgui_controls/FocusNavGroup.h"
    "../public/vgui_controls/Image.h"
    "../public/vgui_controls/Label.h"
    "../public/vgui_controls/Panel.h"
    "../public/vgui_controls/PanelAnimationVar.h"
    "../public/vgui_controls/PanelListPanel.h"
    "../public/vgui_controls/PHandle.h"
    "../public/vgui_controls/RichText.h"
    "../public/vgui_controls/ScrollBar.h"
    "../public/vgui_controls/TextEntry.h"
    "../public/vgui_controls/TextImage.h"
    "../public/vgui_controls/TreeView.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/view_shared.h"
    "../public/vmatrix.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "../public/worldsize.h"
    "animationlayer.h"
    "baseanimatedtextureproxy.h"
    "beamdraw.h"
    "c_ai_basenpc.h"
    "c_baseanimating.h"
    "c_baseanimatingoverlay.h"
    "c_basecombatcharacter.h"
    "c_basecombatweapon.h"
    "c_basedoor.h"
    "c_baseentity.h"
    "c_baseflex.h"
    "c_basenetworkable.h"
    "c_baseplayer.h"
    "c_basetempentity.h"
    "c_baseviewmodel.h"
    "c_clientstats.h"
    "c_func_dust.h"
    "c_gib.h"
    "c_impact_effects.h"
    "c_physbox.h"
    "c_playerlocaldata.h"
    "c_playerresource.h"
    "c_prop_vehicle.h"
    "c_recipientfilter.h"
    "c_rope.h"
    "c_smoke_trail.h"
    "c_soundscape.h"
    "c_splash.h"
    "c_sprite.h"
    "c_te_basebeam.h"
    "c_te_effect_dispatch.h"
    "c_te_legacytempents.h"
    "c_te_particlesystem.h"
    "c_team.h"
    "c_terrainmodmgr.h"
    "c_tracer.h"
    "c_weapon__stubs.h"
    "c_world.h"
    "cbase.h"
    "cdll_client_int.h"
    "cdll_convar.h"
    "cdll_util.h"
    "cl_animevent.h"
    "client_thinklist.h"
    "clienteffectprecachesystem.h"
    "cliententitylist.h"
    "clientleafsystem.h"
    "clientmode.h"
    "clientmode_shared.h"
    "clientsideeffects.h"
    "detailobjectsystem.h"
    "enginesprite.h"
    "fontabc.h"
    "fx.h"
    "fx_blood.h"
    "fx_discreetline.h"
    "fx_envelope.h"
    "fx_fleck.h"
    "fx_impact.h"
    "fx_line.h"
    "fx_quad.h"
    "fx_sparks.h"
    "fx_staticline.h"
    "history_resource.h"
    "hud.h"
    "hud_chat.h"
    "hud_element_helper.h"
    "hud_macros.h"
    "hudelement.h"
    "hudtexturehandle.h"
    "iclassmap.h"
    "icliententityinternal.h"
    "iclientmode.h"
    "iclientvehicle.h"
    "iconnectmsg.h"
    "iconsole.h"
    "idebugoverlaypanel.h"
    "idownloadslider.h"
    "ifpspanel.h"
    "iinput.h"
    "iloadingdisc.h"
    "imessagechars.h"
    "in_main.h"
    "inetgraphpanel.h"
    "initializer.h"
    "input.h"
    "interpolatedvar.h"
    "iprofiling.h"
    "itextmessage.h"
    "ivieweffects.h"
    "iviewrender.h"
    "iviewrender_beams.h"
    "ivmodemanager.h"
    "mat_stub.h"
    "menu.h"
    "movehelper_client.h"
    "networkstringtable_clientdll.h"
    "parsemsg.h"
    "particle_prototype.h"
    "particle_simple3d.h"
    "particle_util.h"
    "particledraw.h"
    "particlemgr.h"
    "particles_ez.h"
    "particles_simple.h"
    "particlesphererenderer.h"
    "physics.h"
    "prediction.h"
    "prediction_private.h"
    "ragdoll.h"
    "rendertexture.h"
    "simple_keys.h"
    "smoke_fog_overlay.h"
    "splinepatch.h"
    "TeamBitmapImage.h"
    "tempent.h"
    "text_message.h"
    "tf2_hud/vgui_healthbar.h"
    "toggletextureproxy.h"
    "vgui_basepanel.h"
    "vgui_bitmapimage.h"
    "vgui_bitmappanel.h"
    "vgui_BudgetBarGraphPanel.h"
    "vgui_BudgetHistoryPanel.h"
    "vgui_BudgetPanel.h"
    "vgui_entityimagepanel.h"
    "vgui_entitypanel.h"
    "vgui_grid.h"
    "vgui_helpers.h"
    "vgui_imagehealthpanel.h"
    "vgui_int.h"
    "vgui_scorepanel.h"
    "vguicenterprint.h"
    "view.h"
    "view_scene.h"
    "ViewConeImage.h"
    "viewrender.h"
    "weapon_selection.h"
    "weapons_resource.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ammodef.cpp"
    "../game_shared/animation.cpp"
    "../game_shared/animation.h"
    "../game_shared/basecombatcharacter_shared.cpp"
    "../game_shared/basecombatweapon_shared.cpp"
    "../game_shared/baseentity_shared.cpp"
    "../game_shared/baseentity_shared.h"
    "../game_shared/basegrenade_shared.cpp"
    "../game_shared/basegrenade_shared.h"
    "../game_shared/baseparticleentity.cpp"
    "../game_shared/baseparticleentity.h"
    "../game_shared/baseplayer_shared.cpp"
    "../game_shared/baseplayer_shared.h"
    "../game_shared/baseviewmodel_shared.cpp"
    "../game_shared/baseviewmodel_shared.h"
    "../game_shared/beam_shared.cpp"
    "../game_shared/beam_shared.h"
    "../game_shared/bone_setup.cpp"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/mapdata_shared.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/predictioncopy.cpp"
    "../game_shared/predictioncopy.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/soundenvelope.h"
    "../game_shared/sprite.cpp"
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/takedamageinfo.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/tf2/weapon_objectselection.h"
    "../game_shared/usermessages.cpp"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_banmgr.cpp"
    "../game_shared/voice_status.cpp"
    "../game_shared/weapon_parse.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/client_class.cpp"
    "../public/collisionutils.cpp"
    "../public/convar.cpp"
    "../public/crtmemdebug.cpp"
    "../public/dt_recv.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/measure_section.cpp"
    "../public/mem_fgets.cpp"
    "../public/mempool.cpp"
    "../public/networkvar.cpp"
    "../public/rope_physics.cpp"
    "../public/sentence.cpp"
    "../public/simple_physics.cpp"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/tgaloader.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utldict.h"
    "../public/utlsymbol.cpp"
    "../public/vallocator.cpp"
    "../public/vmatrix.cpp"
    "alphamaterialproxy.cpp"
    "animatedentitytextureproxy.cpp"
    "animatedtextureproxy.cpp"
    "baseanimatedtextureproxy.cpp"
    "BaseModViewport.cpp"
    "BaseModViewport.h"
    "beamdraw.cpp"
    "c_ai_basehumanoid.cpp"
    "c_ai_basenpc.cpp"
    "c_baseanimating.cpp"
    "c_baseanimatingoverlay.cpp"
    "c_basecombatcharacter.cpp"
    "c_basecombatweapon.cpp"
    "c_basedoor.cpp"
    "c_baseentity.cpp"
    "c_baseflex.cpp"
    "c_basenetworkable.cpp"
    "c_baseplayer.cpp"
    "c_baseviewmodel.cpp"
    "c_breakableprop.cpp"
    "c_breakableprop.h"
    "c_clientstats.cpp"
    "c_dynamiclight.cpp"
    "c_env_screenoverlay.cpp"
    "c_fire_smoke.cpp"
    "c_func_areaportalwindow.cpp"
    "c_func_breakablesurf.cpp"
    "c_func_conveyor.cpp"
    "c_func_dust.cpp"
    "c_func_lod.cpp"
    "c_func_occluder.cpp"
    "c_func_smokevolume.cpp"
    "c_gib.cpp"
    "c_hairball.cpp"
    "c_lightglow.cpp"
    "c_physbox.cpp"
    "c_physicsprop.cpp"
    "c_physicsprop.h"
    "c_plasma.cpp"
    "c_playerresource.cpp"
    "c_props.cpp"
    "c_rope.cpp"
    "c_shadowcontrol.cpp"
    "c_soundscape.cpp"
    "c_sprite.cpp"
    "c_sun.cpp"
    "c_sun.h"
    "c_team.cpp"
    "c_terrainmodmgr.cpp"
    "c_test_proxytoggle.cpp"
    "c_user_message_register.cpp"
    "c_user_message_register.h"
    "c_vguiscreen.cpp"
    "c_vguiscreen.h"
    "c_world.cpp"
    "camomaterialproxy.cpp"
    "cdll_client_int.cpp"
    "cdll_util.cpp"
    "classmap.cpp"
    "client_thinklist.cpp"
    "clienteffectprecachesystem.cpp"
    "cliententitylist.cpp"
    "clientleafsystem.cpp"
    "clientmode_shared.cpp"
    "clientshadowmgr.cpp"
    "clientsideeffects.cpp"
    "clientsideeffects_test.cpp"
    "detailobjectsystem.cpp"
    "dummyproxy.cpp"
    "EffectsClient.cpp"
    "functionproxy.cpp"
    "functionproxy.h"
    "fx_blood.cpp"
    "fx_cube.cpp"
    "fx_explosion.cpp"
    "fx_explosion.h"
    "fx_fleck.cpp"
    "fx_impact.cpp"
    "fx_quad.cpp"
    "fx_shelleject.cpp"
    "fx_staticline.cpp"
    "fx_tracer.cpp"
    "fx_water.cpp"
    "gametrace_client.cpp"
    "geiger.cpp"
    "glow_overlay.cpp"
    "glow_overlay.h"
    "history_resource.cpp"
    "hud.cpp"
    "hud_animationinfo.cpp"
    "hud_chat.cpp"
    "hud_closecaption.cpp"
    "hud_closecaption.h"
    "hud_crosshair.cpp"
    "hud_crosshair.h"
    "hud_element_helper.cpp"
    "hud_msg.cpp"
    "hud_numericdisplay.cpp"
    "hud_numericdisplay.h"
    "hud_pdump.cpp"
    "hud_pdump.h"
    "hud_redraw.cpp"
    "hud_vehicle.cpp"
    "hud_vehicle.h"
    "hud_weapon.cpp"
    "iclientshadowmgr.h"
    "in_camera.cpp"
    "in_joystick.cpp"
    "in_main.cpp"
    "in_mouse.cpp"
    "initializer.cpp"
    "lampbeamproxy.cpp"
    "lamphaloproxy.cpp"
    "mat_stub.cpp"
    "mathproxy.cpp"
    "matrixproxy.cpp"
    "menu.cpp"
    "message.cpp"
    "movehelper_client.cpp"
    "panelmetaclassmgr.cpp"
    "panelmetaclassmgr.h"
    "parsemsg.cpp"
    "particle_collision.cpp"
    "particle_collision.h"
    "particle_proxies.cpp"
    "particle_simple3d.cpp"
    "particlemgr.cpp"
    "particles_ez.cpp"
    "particles_simple.cpp"
    "physics.cpp"
    "physics_main_client.cpp"
    "prediction.cpp"
    "proxyentity.cpp"
    "proxyentity.h"
    "ProxyHealth.cpp"
    "proxyplayer.cpp"
    "proxypupil.cpp"
    "ragdoll.cpp"
    "ragdollexplosionenumerator.h"
    "recvproxy.cpp"
    "recvproxy.h"
    "rendertexture.cpp"
    "simple_keys.cpp"
    "splinepatch.cpp"
    "spritemodel.cpp"
    "text_message.cpp"
    "texturescrollmaterialproxy.cpp"
    "timematerialproxy.cpp"
    "toggletextureproxy.cpp"
    "train.cpp"
    "vgui_basepanel.cpp"
    "vgui_bitmapbutton.cpp"
    "vgui_bitmapbutton.h"
    "vgui_bitmapimage.cpp"
    "vgui_BudgetBarGraphPanel.cpp"
    "vgui_BudgetHistoryPanel.cpp"
    "vgui_BudgetPanel.cpp"
    "vgui_centerstringpanel.cpp"
    "vgui_connectmessagepanel.cpp"
    "vgui_consolepanel.cpp"
    "vgui_debugoverlaypanel.cpp"
    "vgui_downloadsliderpanel.cpp"
    "vgui_fpspanel.cpp"
    "vgui_game_viewport.cpp"
    "vgui_grid.cpp"
    "vgui_int.cpp"
    "vgui_loadingdiscpanel.cpp"
    "vgui_measuretimepanel.cpp"
    "vgui_messagechars.cpp"
    "vgui_netgraphpanel.cpp"
    "vgui_scorepanel.cpp"
    "vgui_textmessagepanel.cpp"
    "vgui_VProfGraphPanel.cpp"
    "vgui_vprofpanel.cpp"
    "vgui_vprofpanel.h"
    "view.cpp"
    "view_beams.cpp"
    "view_effects.cpp"
    "view_scene.cpp"
    "ViewConeImage.cpp"
    "warp_overlay.cpp"
    "weapon_selection.cpp"
    "weapons_resource.cpp"
    "WorldDimsProxy.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__CounterStrike_DLL
    "../game_shared/cstrike/cs_gamemovement.cpp"
    "../game_shared/cstrike/cs_gamerules.cpp"
    "../game_shared/cstrike/cs_gamerules.h"
    "../game_shared/cstrike/cs_player_shared.cpp"
    "../game_shared/cstrike/cs_playeranimstate.cpp"
    "../game_shared/cstrike/cs_playeranimstate.h"
    "../game_shared/cstrike/cs_shareddefs.cpp"
    "../game_shared/cstrike/cs_usermessages.cpp"
    "../game_shared/cstrike/cs_weapon_parse.cpp"
    "../game_shared/cstrike/cs_weapon_parse.h"
    "../game_shared/cstrike/weapon_ak47.cpp"
    "../game_shared/cstrike/weapon_aug.cpp"
    "../game_shared/cstrike/weapon_awp.cpp"
    "../game_shared/cstrike/weapon_basecsgrenade.cpp"
    "../game_shared/cstrike/weapon_basecsgrenade.h"
    "../game_shared/cstrike/weapon_c4.cpp"
    "../game_shared/cstrike/weapon_c4.h"
    "../game_shared/cstrike/weapon_csbase.cpp"
    "../game_shared/cstrike/weapon_csbase.h"
    "../game_shared/cstrike/weapon_csbasegun.cpp"
    "../game_shared/cstrike/weapon_csbasegun.h"
    "../game_shared/cstrike/weapon_deagle.cpp"
    "../game_shared/cstrike/weapon_famas.cpp"
    "../game_shared/cstrike/weapon_fiveseven.cpp"
    "../game_shared/cstrike/weapon_flashbang.cpp"
    "../game_shared/cstrike/weapon_g3sg1.cpp"
    "../game_shared/cstrike/weapon_galil.cpp"
    "../game_shared/cstrike/weapon_glock.cpp"
    "../game_shared/cstrike/weapon_hegrenade.cpp"
    "../game_shared/cstrike/weapon_knife.cpp"
    "../game_shared/cstrike/weapon_knife.h"
    "../game_shared/cstrike/weapon_m249.cpp"
    "../game_shared/cstrike/weapon_m3.cpp"
    "../game_shared/cstrike/weapon_m4a1.cpp"
    "../game_shared/cstrike/weapon_mac10.cpp"
    "../game_shared/cstrike/weapon_mp5navy.cpp"
    "../game_shared/cstrike/weapon_p228.cpp"
    "../game_shared/cstrike/weapon_p90.cpp"
    "../game_shared/cstrike/weapon_scout.cpp"
    "../game_shared/cstrike/weapon_sg550.cpp"
    "../game_shared/cstrike/weapon_sg552.cpp"
    "../game_shared/cstrike/weapon_ump45.cpp"
    "../game_shared/cstrike/weapon_usp.cpp"
    "cstrike/c_cs_player.cpp"
    "cstrike/c_cs_player.h"
    "cstrike/c_cs_team.cpp"
    "cstrike/c_cs_team.h"
    "cstrike/c_csrootpanel.cpp"
    "cstrike/c_csrootpanel.h"
    "cstrike/clientmode_csnormal.cpp"
    "cstrike/clientmode_csnormal.h"
    "cstrike/cs_hud_ammo.cpp"
    "cstrike/cs_hud_damageindicator.cpp"
    "cstrike/cs_hud_health.cpp"
    "cstrike/cs_hud_weaponselection.cpp"
    "cstrike/cs_in_main.cpp"
    "cstrike/cs_prediction.cpp"
    "cstrike/fx_cs_impacts.cpp"
    "cstrike/hud_account.cpp"
    "cstrike/hud_armor.cpp"
    "cstrike/hud_c4.cpp"
    "cstrike/hud_progressbar.cpp"
    "cstrike/hud_roundtimer.cpp"
    "cstrike/hud_shopping_cart.cpp"
    "cstrike/mouseoverpanelbutton.h"
    "cstrike/vgui_rootpanel_cs.cpp"
)
source_group("Source Files\\CounterStrike DLL" FILES ${Source_Files__CounterStrike_DLL})

set(Source_Files__CounterStrike_DLL__vgui
    "cstrike/VGUI/buymenu.cpp"
    "cstrike/VGUI/buymenu.h"
    "cstrike/VGUI/buymouseoverhtmlbutton.h"
    "cstrike/VGUI/buymouseoverpanelbutton.h"
    "cstrike/VGUI/buysubmenu.cpp"
    "cstrike/VGUI/buysubmenu.h"
    "cstrike/VGUI/counterstrikeviewport.cpp"
    "cstrike/VGUI/counterstrikeviewport.h"
    "cstrike/VGUI/counterstrikeviewport_interface.cpp"
    "cstrike/VGUI/cstrikeclassmenu.cpp"
    "cstrike/VGUI/cstrikeclassmenu.h"
    "cstrike/VGUI/cstrikeclientscoreboard.cpp"
    "cstrike/VGUI/cstrikeclientscoreboard.h"
    "cstrike/VGUI/cstrikespectatorgui.cpp"
    "cstrike/VGUI/cstrikespectatorgui.h"
    "cstrike/VGUI/cstriketeammenu.cpp"
    "cstrike/VGUI/cstriketeammenu.h"
    "cstrike/VGUI/icstrikeviewport.h"
    "cstrike/VGUI/icstrikeviewportmsgs.h"
)
source_group("Source Files\\CounterStrike DLL\\vgui" FILES ${Source_Files__CounterStrike_DLL__vgui})

set(Source_Files__HL2_DLL
    "hl2_hud/c_basehelicopter.h"
    "hl2_hud/c_basehlcombatweapon.h"
    "hl2_hud/clientmode_hlnormal.h"
    "hl2_hud/fx_antlion.cpp"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/tf2/weapon_shield.h"
    "tf2_hud/c_baseobject.h"
    "tf2_hud/c_hint_events.h"
    "tf2_hud/c_vehicle_teleport_station.h"
    "tf2_hud/c_walker_base.h"
    "tf2_hud/c_walker_ministrider.h"
    "tf2_hud/c_walker_strider.h"
    "tf2_hud/clientmode_commander.h"
    "tf2_hud/commanderoverlay.h"
    "tf2_hud/ground_line.h"
    "tf2_hud/hintitembase.h"
    "tf2_hud/mapdata.h"
    "tf2_hud/maxplayers.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Movement
    "../game_shared/tf2/tf_gamemovement_sapper.h"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__Temporary_Entities
    "c_basetempentity.cpp"
    "c_effects.cpp"
    "c_impact_effects.cpp"
    "c_movie_explosion.cpp"
    "c_particle_fire.cpp"
    "c_particle_smokegrenade.cpp"
    "c_prop_vehicle.cpp"
    "c_recipientfilter.cpp"
    "c_smoke_trail.cpp"
    "c_smokestack.cpp"
    "c_splash.cpp"
    "c_steamjet.cpp"
    "c_te.cpp"
    "c_te_armorricochet.cpp"
    "c_te_basebeam.cpp"
    "c_te_beamentpoint.cpp"
    "c_te_beaments.cpp"
    "c_te_beamlaser.cpp"
    "c_te_beampoints.cpp"
    "c_te_beamring.cpp"
    "c_te_beamringpoint.cpp"
    "c_te_beamspline.cpp"
    "c_te_bloodsprite.cpp"
    "c_te_bloodstream.cpp"
    "c_te_breakmodel.cpp"
    "c_te_bspdecal.cpp"
    "c_te_bubbles.cpp"
    "c_te_bubbletrail.cpp"
    "c_te_decal.cpp"
    "c_te_dynamiclight.cpp"
    "c_te_effect_dispatch.cpp"
    "c_te_energysplash.cpp"
    "c_te_explosion.cpp"
    "c_te_fizz.cpp"
    "c_te_fogripple.cpp"
    "c_te_footprint.cpp"
    "c_te_glassshatter.cpp"
    "c_te_glowsprite.cpp"
    "c_te_impact.cpp"
    "c_te_killplayerattachments.cpp"
    "c_te_largefunnel.cpp"
    "c_te_legacytempents.cpp"
    "c_te_muzzleflash.cpp"
    "c_te_particlesystem.cpp"
    "c_te_playerdecal.cpp"
    "c_te_showline.cpp"
    "c_te_smoke.cpp"
    "c_te_sparks.cpp"
    "c_te_sprite.cpp"
    "c_te_spritespray.cpp"
    "c_te_textmessage.cpp"
    "c_te_worlddecal.cpp"
    "c_testtraceline.cpp"
    "c_tracer.cpp"
    "fx.cpp"
    "fx_discreetline.cpp"
    "fx_envelope.cpp"
    "fx_line.cpp"
    "fx_sparks.cpp"
    "particlesphererenderer.cpp"
    "smoke_fog_overlay.cpp"
)
source_group("Source Files\\Temporary Entities" FILES ${Source_Files__Temporary_Entities})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__CounterStrike_DLL}
    ${Source_Files__CounterStrike_DLL__vgui}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__Temporary_Entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Clients")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "client"
        TARGET_NAME_RELEASE  "client"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_CounterStrike"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_CounterStrike"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "client_cstrike"
        ARCHIVE_OUTPUT_NAME_RELEASE  "client_cstrike"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike/VGUI;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/cstrike"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike/VGUI;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/cstrike"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "CSTRIKE_DLL;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "CSTRIKE_DLL;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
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
            ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /W4;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/rope_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/sheetsimulator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/bitbuf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/checksum_crc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/client_class.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/convar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/crtmemdebug.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/dt_recv.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/measure_section.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mempool.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mem_fgets.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/networkvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/sentence.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/stringregistry.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/tier0/memoverride.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/vallocator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_joystick.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_mouse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(rendertexture.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:libcd.lib;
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT ".\\..\\..\\cstrike\\bin\\client.dll;.\\..\\..\\cstrike\\bin\\client.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist .\\..\\..\\cstrike\\bin\\client.dll attrib -r .\\..\\..\\cstrike\\bin\\client.dll
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\cstrike\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\client.pdb"
        COMMAND  $<CONFIG:Release> if exist .\\..\\..\\cstrike\\bin\\client.dll attrib -r .\\..\\..\\cstrike\\bin\\client.dll
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\cstrike\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\client.pdb"
        COMMENT "Copying to cstrike\\bin"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    game_controls
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
    )
endif()



























set(PROJECT_NAME client_tf2)

################################################################################
# Source groups
################################################################################
set(Header_Files
    "../common/con_nprint.h"
    "../engine/cl_ents_parse.h"
    "../game_shared/ai_activity.h"
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/bone_setup.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.h"
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/hl_movedata.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/interval.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/npcevent.h"
    "../game_shared/physics_shared.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sheetsimulator.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/sprite.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/touchlink.h"
    "../game_shared/util_shared.h"
    "../game_shared/vgui_defaultinputsignal.h"
    "../game_shared/voice_banmgr.h"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/voice_status.h"
    "../game_shared/vphysics_sound.h"
    "../game_shared/weapon_parse.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bsptreedata.h"
    "../public/bumpvects.h"
    "../public/cache_user.h"
    "../public/cdll_int.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_command.h"
    "../public/client_textmessage.h"
    "../public/clientstats.h"
    "../public/cmodel.h"
    "../public/collisionutils.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/convar.h"
    "../public/coordsize.h"
    "../public/crtmemdebug.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/edict.h"
    "../public/engine/IClientLeafSystem.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/ishadowmgr.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivdebugoverlay.h"
    "../public/engine/ivmodelinfo.h"
    "../public/engine/ivmodelrender.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gamebspfile.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/icliententitylist.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientthinkable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/iefx.h"
    "../public/ienginevgui.h"
    "../public/igamemovement.h"
    "../public/IGameUIFuncs.h"
    "../public/ihandleentity.h"
    "../public/imageloader.h"
    "../public/inetgraph.h"
    "../public/inetworkstringtableclient.h"
    "../public/interface.h"
    "../public/iprediction.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/istudiorender.h"
    "../public/ivguicenterprint.h"
    "../public/ivrenderview.h"
    "../public/kbutton.h"
    "../public/keydefs.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialproxy.h"
    "../public/materialsystem/imaterialsystem.h"
    "../public/materialsystem/imaterialsystemhardwareconfig.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/materialsystem/imesh.h"
    "../public/materialsystem/itexture.h"
    "../public/mathlib.h"
    "../public/measure_section.h"
    "../public/mem_fgets.h"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/mouthinfo.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.h"
    "../public/overlaytext.h"
    "../public/physdll.h"
    "../public/pixelwriter.h"
    "../public/plane.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/r_efx.h"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/s3_intrf.h"
    "../public/saverestoretypes.h"
    "../public/sentence.h"
    "../public/server_class.h"
    "../public/shake.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.h"
    "../public/smartptr.h"
    "../public/soundflags.h"
    "../public/soundinfo.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/studio.h"
    "../public/surfinfo.h"
    "../public/terrainmod.h"
    "../public/tgaloader.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/touchlist.h"
    "../public/usercmd.h"
    "../public/utlbidirectionalset.h"
    "../public/utlbuffer.h"
    "../public/utlfixedlinkedlist.h"
    "../public/utlfixedmemory.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlmultilist.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlsymbol.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vgui/Cursor.h"
    "../public/vgui/Dar.h"
    "../public/vgui/IClientPanel.h"
    "../public/vgui/IHTML.h"
    "../public/vgui/IImage.h"
    "../public/vgui/IInput.h"
    "../public/vgui/IInputInternal.h"
    "../public/vgui/ILocalize.h"
    "../public/vgui/IPanel.h"
    "../public/vgui/IScheme.h"
    "../public/vgui/ISurface.h"
    "../public/vgui/ISystem.h"
    "../public/vgui/IVGui.h"
    "../public/vgui/KeyCode.h"
    "../public/vgui/MessageMap.h"
    "../public/vgui/MouseCode.h"
    "../public/vgui/VGUI.h"
    "../public/vgui_controls/AnimationController.h"
    "../public/vgui_controls/Button.h"
    "../public/vgui_controls/Controls.h"
    "../public/vgui_controls/EditablePanel.h"
    "../public/vgui_controls/FocusNavGroup.h"
    "../public/vgui_controls/Image.h"
    "../public/vgui_controls/Label.h"
    "../public/vgui_controls/Panel.h"
    "../public/vgui_controls/PanelAnimationVar.h"
    "../public/vgui_controls/PanelListPanel.h"
    "../public/vgui_controls/PHandle.h"
    "../public/vgui_controls/RichText.h"
    "../public/vgui_controls/ScrollBar.h"
    "../public/vgui_controls/TextEntry.h"
    "../public/vgui_controls/TextImage.h"
    "../public/vgui_controls/TreeView.h"
    "../public/VGuiMatSurface/IMatSystemSurface.h"
    "../public/view_shared.h"
    "../public/vmatrix.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/icommandline.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/vtf/vtf.h"
    "../public/worldsize.h"
    "animationlayer.h"
    "baseanimatedtextureproxy.h"
    "beamdraw.h"
    "c_ai_basenpc.h"
    "c_baseanimating.h"
    "c_baseanimatingoverlay.h"
    "c_basecombatcharacter.h"
    "c_basecombatweapon.h"
    "c_basedoor.h"
    "c_baseentity.h"
    "c_baseflex.h"
    "c_basenetworkable.h"
    "c_baseplayer.h"
    "c_basetempentity.h"
    "c_baseviewmodel.h"
    "c_clientstats.h"
    "c_func_dust.h"
    "c_gib.h"
    "c_impact_effects.h"
    "c_physbox.h"
    "c_playerlocaldata.h"
    "c_playerresource.h"
    "c_prop_vehicle.h"
    "c_recipientfilter.h"
    "c_rope.h"
    "c_smoke_trail.h"
    "c_soundscape.h"
    "c_splash.h"
    "c_sprite.h"
    "c_te_basebeam.h"
    "c_te_effect_dispatch.h"
    "c_te_legacytempents.h"
    "c_te_particlesystem.h"
    "c_team.h"
    "c_terrainmodmgr.h"
    "c_tracer.h"
    "c_weapon__stubs.h"
    "c_world.h"
    "cbase.h"
    "cdll_client_int.h"
    "cdll_convar.h"
    "cdll_util.h"
    "cl_animevent.h"
    "client_thinklist.h"
    "clienteffectprecachesystem.h"
    "cliententitylist.h"
    "clientleafsystem.h"
    "clientmode.h"
    "clientmode_shared.h"
    "clientsideeffects.h"
    "detailobjectsystem.h"
    "enginesprite.h"
    "fontabc.h"
    "fx.h"
    "fx_blood.h"
    "fx_discreetline.h"
    "fx_envelope.h"
    "fx_fleck.h"
    "fx_impact.h"
    "fx_line.h"
    "fx_quad.h"
    "fx_sparks.h"
    "fx_staticline.h"
    "history_resource.h"
    "hud.h"
    "hud_chat.h"
    "hud_element_helper.h"
    "hud_macros.h"
    "hudelement.h"
    "hudtexturehandle.h"
    "iclassmap.h"
    "icliententityinternal.h"
    "iclientmode.h"
    "iclientvehicle.h"
    "iconnectmsg.h"
    "iconsole.h"
    "idebugoverlaypanel.h"
    "idownloadslider.h"
    "ifpspanel.h"
    "iinput.h"
    "iloadingdisc.h"
    "imessagechars.h"
    "in_main.h"
    "inetgraphpanel.h"
    "initializer.h"
    "input.h"
    "interpolatedvar.h"
    "iprofiling.h"
    "itextmessage.h"
    "ivieweffects.h"
    "iviewrender.h"
    "iviewrender_beams.h"
    "ivmodemanager.h"
    "mat_stub.h"
    "menu.h"
    "movehelper_client.h"
    "networkstringtable_clientdll.h"
    "parsemsg.h"
    "particle_prototype.h"
    "particle_simple3d.h"
    "particle_util.h"
    "particledraw.h"
    "particlemgr.h"
    "particles_ez.h"
    "particles_simple.h"
    "particlesphererenderer.h"
    "physics.h"
    "prediction.h"
    "prediction_private.h"
    "ragdoll.h"
    "rendertexture.h"
    "simple_keys.h"
    "smoke_fog_overlay.h"
    "splinepatch.h"
    "TeamBitmapImage.h"
    "tempent.h"
    "text_message.h"
    "tf2_hud/vgui_healthbar.h"
    "toggletextureproxy.h"
    "vgui_basepanel.h"
    "vgui_bitmapimage.h"
    "vgui_bitmappanel.h"
    "vgui_BudgetBarGraphPanel.h"
    "vgui_BudgetHistoryPanel.h"
    "vgui_BudgetPanel.h"
    "vgui_entityimagepanel.h"
    "vgui_entitypanel.h"
    "vgui_grid.h"
    "vgui_helpers.h"
    "vgui_imagehealthpanel.h"
    "vgui_int.h"
    "vgui_scorepanel.h"
    "vguicenterprint.h"
    "view.h"
    "view_scene.h"
    "ViewConeImage.h"
    "viewrender.h"
    "weapon_selection.h"
    "weapons_resource.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ammodef.cpp"
    "../game_shared/animation.cpp"
    "../game_shared/animation.h"
    "../game_shared/basecombatcharacter_shared.cpp"
    "../game_shared/basecombatweapon_shared.cpp"
    "../game_shared/basecombatweapon_shared.h"
    "../game_shared/baseentity_shared.cpp"
    "../game_shared/baseentity_shared.h"
    "../game_shared/basegrenade_shared.cpp"
    "../game_shared/basegrenade_shared.h"
    "../game_shared/baseparticleentity.cpp"
    "../game_shared/baseparticleentity.h"
    "../game_shared/baseplayer_shared.cpp"
    "../game_shared/baseplayer_shared.h"
    "../game_shared/baseviewmodel_shared.cpp"
    "../game_shared/baseviewmodel_shared.h"
    "../game_shared/beam_shared.cpp"
    "../game_shared/beam_shared.h"
    "../game_shared/bone_setup.cpp"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/mapdata_shared.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/predictioncopy.cpp"
    "../game_shared/predictioncopy.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/soundenvelope.h"
    "../game_shared/sprite.cpp"
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/takedamageinfo.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/tf2/weapon_objectselection.h"
    "../game_shared/usermessages.cpp"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_banmgr.cpp"
    "../game_shared/voice_status.cpp"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/client_class.cpp"
    "../public/collisionutils.cpp"
    "../public/convar.cpp"
    "../public/crtmemdebug.cpp"
    "../public/dt_recv.cpp"
    "../public/filesystem_helpers.cpp"
    "../public/imageloader.cpp"
    "../public/interface.cpp"
    "../public/mathlib.cpp"
    "../public/measure_section.cpp"
    "../public/mem_fgets.cpp"
    "../public/mempool.cpp"
    "../public/networkvar.cpp"
    "../public/rope_physics.cpp"
    "../public/sentence.cpp"
    "../public/simple_physics.cpp"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/tgaloader.cpp"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utldict.h"
    "../public/utlsymbol.cpp"
    "../public/vallocator.cpp"
    "../public/vmatrix.cpp"
    "alphamaterialproxy.cpp"
    "animatedentitytextureproxy.cpp"
    "animatedtextureproxy.cpp"
    "baseanimatedtextureproxy.cpp"
    "beamdraw.cpp"
    "c_ai_basehumanoid.cpp"
    "c_ai_basenpc.cpp"
    "c_baseanimating.cpp"
    "c_baseanimatingoverlay.cpp"
    "c_basecombatcharacter.cpp"
    "c_basecombatweapon.cpp"
    "c_basedoor.cpp"
    "c_baseentity.cpp"
    "c_baseflex.cpp"
    "c_basenetworkable.cpp"
    "c_baseplayer.cpp"
    "c_baseviewmodel.cpp"
    "c_breakableprop.cpp"
    "c_breakableprop.h"
    "c_clientstats.cpp"
    "c_dynamiclight.cpp"
    "c_env_screenoverlay.cpp"
    "c_fire_smoke.cpp"
    "c_func_areaportalwindow.cpp"
    "c_func_breakablesurf.cpp"
    "c_func_conveyor.cpp"
    "c_func_dust.cpp"
    "c_func_lod.cpp"
    "c_func_occluder.cpp"
    "c_func_smokevolume.cpp"
    "c_gib.cpp"
    "c_hairball.cpp"
    "c_lightglow.cpp"
    "c_physbox.cpp"
    "c_physicsprop.cpp"
    "c_physicsprop.h"
    "c_plasma.cpp"
    "c_playerresource.cpp"
    "c_props.cpp"
    "c_rope.cpp"
    "c_shadowcontrol.cpp"
    "c_soundscape.cpp"
    "c_sprite.cpp"
    "c_sun.cpp"
    "c_sun.h"
    "c_team.cpp"
    "c_terrainmodmgr.cpp"
    "c_test_proxytoggle.cpp"
    "c_user_message_register.cpp"
    "c_user_message_register.h"
    "c_vguiscreen.cpp"
    "c_vguiscreen.h"
    "c_world.cpp"
    "camomaterialproxy.cpp"
    "cdll_client_int.cpp"
    "cdll_util.cpp"
    "classmap.cpp"
    "client_thinklist.cpp"
    "clienteffectprecachesystem.cpp"
    "cliententitylist.cpp"
    "clientleafsystem.cpp"
    "clientmode_shared.cpp"
    "clientshadowmgr.cpp"
    "clientsideeffects.cpp"
    "clientsideeffects_test.cpp"
    "detailobjectsystem.cpp"
    "dummyproxy.cpp"
    "EffectsClient.cpp"
    "functionproxy.cpp"
    "functionproxy.h"
    "fx_blood.cpp"
    "fx_cube.cpp"
    "fx_explosion.cpp"
    "fx_explosion.h"
    "fx_fleck.cpp"
    "fx_impact.cpp"
    "fx_quad.cpp"
    "fx_shelleject.cpp"
    "fx_staticline.cpp"
    "fx_tracer.cpp"
    "fx_water.cpp"
    "gametrace_client.cpp"
    "geiger.cpp"
    "glow_overlay.cpp"
    "glow_overlay.h"
    "history_resource.cpp"
    "hud.cpp"
    "hud_animationinfo.cpp"
    "hud_chat.cpp"
    "hud_closecaption.cpp"
    "hud_closecaption.h"
    "hud_crosshair.cpp"
    "hud_crosshair.h"
    "hud_element_helper.cpp"
    "hud_msg.cpp"
    "hud_pdump.cpp"
    "hud_pdump.h"
    "hud_redraw.cpp"
    "hud_vehicle.cpp"
    "hud_vehicle.h"
    "hud_weapon.cpp"
    "iclientshadowmgr.h"
    "in_camera.cpp"
    "in_joystick.cpp"
    "in_main.cpp"
    "in_mouse.cpp"
    "initializer.cpp"
    "lampbeamproxy.cpp"
    "lamphaloproxy.cpp"
    "mat_stub.cpp"
    "mathproxy.cpp"
    "matrixproxy.cpp"
    "menu.cpp"
    "message.cpp"
    "movehelper_client.cpp"
    "panelmetaclassmgr.cpp"
    "panelmetaclassmgr.h"
    "parsemsg.cpp"
    "particle_collision.cpp"
    "particle_collision.h"
    "particle_proxies.cpp"
    "particle_simple3d.cpp"
    "particlemgr.cpp"
    "particles_ez.cpp"
    "particles_simple.cpp"
    "physics.cpp"
    "physics_main_client.cpp"
    "prediction.cpp"
    "proxyentity.cpp"
    "proxyentity.h"
    "ProxyHealth.cpp"
    "proxyplayer.cpp"
    "proxypupil.cpp"
    "ragdoll.cpp"
    "ragdollexplosionenumerator.h"
    "recvproxy.cpp"
    "recvproxy.h"
    "rendertexture.cpp"
    "simple_keys.cpp"
    "splinepatch.cpp"
    "spritemodel.cpp"
    "TeamBitmapImage.cpp"
    "text_message.cpp"
    "texturescrollmaterialproxy.cpp"
    "timematerialproxy.cpp"
    "toggletextureproxy.cpp"
    "train.cpp"
    "vgui_basepanel.cpp"
    "vgui_bitmapbutton.cpp"
    "vgui_bitmapbutton.h"
    "vgui_bitmapimage.cpp"
    "vgui_BudgetBarGraphPanel.cpp"
    "vgui_BudgetHistoryPanel.cpp"
    "vgui_BudgetPanel.cpp"
    "vgui_centerstringpanel.cpp"
    "vgui_connectmessagepanel.cpp"
    "vgui_consolepanel.cpp"
    "vgui_debugoverlaypanel.cpp"
    "vgui_downloadsliderpanel.cpp"
    "vgui_fpspanel.cpp"
    "vgui_game_viewport.cpp"
    "vgui_grid.cpp"
    "vgui_int.cpp"
    "vgui_loadingdiscpanel.cpp"
    "vgui_measuretimepanel.cpp"
    "vgui_messagechars.cpp"
    "vgui_netgraphpanel.cpp"
    "vgui_scorepanel.cpp"
    "vgui_textmessagepanel.cpp"
    "vgui_VProfGraphPanel.cpp"
    "vgui_vprofpanel.cpp"
    "vgui_vprofpanel.h"
    "view.cpp"
    "view_beams.cpp"
    "view_effects.cpp"
    "view_scene.cpp"
    "ViewConeImage.cpp"
    "warp_overlay.cpp"
    "weapon_selection.cpp"
    "weapons_resource.cpp"
    "WorldDimsProxy.cpp"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL2_DLL
    "hl2_hud/c_basehelicopter.h"
    "hl2_hud/c_basehlcombatweapon.h"
    "hl2_hud/c_basehlplayer.h"
    "hl2_hud/clientmode_hlnormal.h"
    "hl2_hud/fx_bugbait.cpp"
    "hl2_hud/hud_blood.cpp"
    "hl2_hud/hud_flashlight.cpp"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../dlls/tf2_dll/c_obj_armor_upgrade.cpp"
    "../game_shared/basetfplayer_shared.h"
    "../game_shared/env_meteor_shared.cpp"
    "../game_shared/env_meteor_shared.h"
    "../game_shared/tf2/baseobject_shared.cpp"
    "../game_shared/tf2/baseobject_shared.h"
    "../game_shared/tf2/basetfcombatweapon_shared.cpp"
    "../game_shared/tf2/basetfcombatweapon_shared.h"
    "../game_shared/tf2/basetfplayer_shared.cpp"
    "../game_shared/tf2/basetfvehicle.cpp"
    "../game_shared/tf2/basetfvehicle.h"
    "../game_shared/tf2/env_laserdesignation.cpp"
    "../game_shared/tf2/env_laserdesignation.h"
    "../game_shared/tf2/gasoline_shared.h"
    "../game_shared/tf2/grenade_base_empable.cpp"
    "../game_shared/tf2/grenade_base_empable.h"
    "../game_shared/tf2/grenade_emp.cpp"
    "../game_shared/tf2/grenade_emp.h"
    "../game_shared/tf2/plasmaprojectile.cpp"
    "../game_shared/tf2/plasmaprojectile.h"
    "../game_shared/tf2/plasmaprojectile_shared.cpp"
    "../game_shared/tf2/plasmaprojectile_shared.h"
    "../game_shared/tf2/techtree.cpp"
    "../game_shared/tf2/techtree.h"
    "../game_shared/tf2/techtree_parse.cpp"
    "../game_shared/tf2/tf_gamerules.cpp"
    "../game_shared/tf2/tf_gamerules.h"
    "../game_shared/tf2/tf_hints.h"
    "../game_shared/tf2/tf_obj_base_manned_gun.cpp"
    "../game_shared/tf2/tf_obj_base_manned_gun.h"
    "../game_shared/tf2/tf_obj_basedrivergun_shared.cpp"
    "../game_shared/tf2/tf_obj_basedrivergun_shared.h"
    "../game_shared/tf2/tf_obj_baseupgrade_shared.cpp"
    "../game_shared/tf2/tf_obj_baseupgrade_shared.h"
    "../game_shared/tf2/tf_obj_driver_machinegun_shared.cpp"
    "../game_shared/tf2/tf_obj_driver_machinegun_shared.h"
    "../game_shared/tf2/tf_obj_manned_plasmagun.cpp"
    "../game_shared/tf2/tf_obj_manned_plasmagun_shared.cpp"
    "../game_shared/tf2/tf_shareddefs.cpp"
    "../game_shared/tf2/tf_shield_mobile_shared.cpp"
    "../game_shared/tf2/tf_usermessages.cpp"
    "../game_shared/tf2/tfclassdata_shared.h"
    "../game_shared/tf2/vehicle_mortar_shared.h"
    "../game_shared/tf2/weapon_arcwelder.cpp"
    "../game_shared/tf2/weapon_basecombatobject.cpp"
    "../game_shared/tf2/weapon_basecombatobject.h"
    "../game_shared/tf2/weapon_combat_basegrenade.cpp"
    "../game_shared/tf2/weapon_combat_basegrenade.h"
    "../game_shared/tf2/weapon_combat_burstrifle.cpp"
    "../game_shared/tf2/weapon_combat_grenade.cpp"
    "../game_shared/tf2/weapon_combat_grenade_emp.cpp"
    "../game_shared/tf2/weapon_combat_laserrifle.cpp"
    "../game_shared/tf2/weapon_combat_plasma_grenade_launcher.cpp"
    "../game_shared/tf2/weapon_combat_plasmarifle.cpp"
    "../game_shared/tf2/weapon_combat_shotgun.cpp"
    "../game_shared/tf2/weapon_combat_usedwithshieldbase.cpp"
    "../game_shared/tf2/weapon_combat_usedwithshieldbase.h"
    "../game_shared/tf2/weapon_combatshield.cpp"
    "../game_shared/tf2/weapon_combatshield.h"
    "../game_shared/tf2/weapon_drainbeam.cpp"
    "../game_shared/tf2/weapon_drainbeam.h"
    "../game_shared/tf2/weapon_flame_thrower.cpp"
    "../game_shared/tf2/weapon_flame_thrower.h"
    "../game_shared/tf2/weapon_gas_can.cpp"
    "../game_shared/tf2/weapon_gas_can.h"
    "../game_shared/tf2/weapon_grenade_rocket.cpp"
    "../game_shared/tf2/weapon_grenade_rocket.h"
    "../game_shared/tf2/weapon_harpoon.cpp"
    "../game_shared/tf2/weapon_limpetmine.cpp"
    "../game_shared/tf2/weapon_minigun.cpp"
    "../game_shared/tf2/weapon_obj_rallyflag.cpp"
    "../game_shared/tf2/weapon_objectselection.cpp"
    "../game_shared/tf2/weapon_repairgun.cpp"
    "../game_shared/tf2/weapon_repairgun.h"
    "../game_shared/tf2/weapon_rocketlauncher.cpp"
    "../game_shared/tf2/weapon_rocketlauncher.h"
    "../game_shared/tf2/weapon_shield.cpp"
    "../game_shared/tf2/weapon_shield.h"
    "../game_shared/tf2/weapon_shieldgrenade.cpp"
    "../game_shared/tf2/weapon_twohandedcontainer.cpp"
    "../game_shared/tf2/weapon_twohandedcontainer.h"
    "../game_shared/tf_gamemovement.h"
    "../game_shared/tf_movedata.h"
    "../game_shared/tf_reconvars.cpp"
    "../game_shared/tf_reconvars.h"
    "../game_shared/tf_shareddefs.h"
    "../game_shared/tf_shieldshared.cpp"
    "../game_shared/tf_shieldshared.h"
    "../game_shared/tf_tacticalmap.cpp"
    "../game_shared/tf_vehicleshared.h"
    "tf2_hud/c_basecombatcharacter_tf2.cpp"
    "tf2_hud/c_basefourwheelvehicle.cpp"
    "tf2_hud/c_basefourwheelvehicle.h"
    "tf2_hud/c_baseobject.cpp"
    "tf2_hud/c_baseobject.h"
    "tf2_hud/c_basetfplayer.cpp"
    "tf2_hud/c_basetfplayer.h"
    "tf2_hud/c_controlzone.cpp"
    "tf2_hud/c_controlzone.h"
    "tf2_hud/c_demo_entities.cpp"
    "tf2_hud/c_demo_entities.h"
    "tf2_hud/c_effect_shootingstar.cpp"
    "tf2_hud/c_effect_shootingstar.h"
    "tf2_hud/c_entity_burn_effect.cpp"
    "tf2_hud/c_entity_burn_effect.h"
    "tf2_hud/c_env_meteor.cpp"
    "tf2_hud/c_env_meteor.h"
    "tf2_hud/c_func_construction_yard.cpp"
    "tf2_hud/c_func_resource.cpp"
    "tf2_hud/c_func_resource.h"
    "tf2_hud/c_gasoline_blob.cpp"
    "tf2_hud/c_gasoline_blob.h"
    "tf2_hud/c_grenade_antipersonnel.cpp"
    "tf2_hud/c_grenade_limpetmine.cpp"
    "tf2_hud/c_grenade_objectsapper.cpp"
    "tf2_hud/c_grenade_rocket.cpp"
    "tf2_hud/c_harpoon.cpp"
    "tf2_hud/c_hint_events.cpp"
    "tf2_hud/c_hint_events.h"
    "tf2_hud/c_info_act.cpp"
    "tf2_hud/c_info_act.h"
    "tf2_hud/c_info_customtech.cpp"
    "tf2_hud/c_maker_bughole.cpp"
    "tf2_hud/c_obj_barbed_wire.cpp"
    "tf2_hud/c_obj_barbed_wire.h"
    "tf2_hud/c_obj_base_manned_gun.cpp"
    "tf2_hud/c_obj_base_manned_gun.h"
    "tf2_hud/c_obj_buff_station.cpp"
    "tf2_hud/c_obj_bunker.cpp"
    "tf2_hud/c_obj_dragonsteeth.cpp"
    "tf2_hud/c_obj_empgenerator.cpp"
    "tf2_hud/c_obj_explosives.cpp"
    "tf2_hud/c_obj_manned_missilelauncher.cpp"
    "tf2_hud/c_obj_manned_shield.cpp"
    "tf2_hud/c_obj_mapdefined.cpp"
    "tf2_hud/c_obj_mapdefined.h"
    "tf2_hud/c_obj_mcv_selection_panel.cpp"
    "tf2_hud/c_obj_mortar.cpp"
    "tf2_hud/c_obj_powerpack.cpp"
    "tf2_hud/c_obj_rallyflag.cpp"
    "tf2_hud/c_obj_resourcepump.cpp"
    "tf2_hud/c_obj_resourcepump.h"
    "tf2_hud/c_obj_respawn_station.cpp"
    "tf2_hud/c_obj_respawn_station.h"
    "tf2_hud/c_obj_resupply.cpp"
    "tf2_hud/c_obj_sandbag_bunker.cpp"
    "tf2_hud/c_obj_selfheal.cpp"
    "tf2_hud/c_obj_sentrygun.h"
    "tf2_hud/c_obj_shieldwall.cpp"
    "tf2_hud/c_obj_tower.cpp"
    "tf2_hud/c_obj_tunnel.cpp"
    "tf2_hud/c_obj_vehicleboost.cpp"
    "tf2_hud/c_objectsentrygun.cpp"
    "tf2_hud/c_order.cpp"
    "tf2_hud/c_order.h"
    "tf2_hud/c_order_assist.cpp"
    "tf2_hud/c_order_assist.h"
    "tf2_hud/c_order_buildsentrygun.cpp"
    "tf2_hud/c_order_buildsentrygun.h"
    "tf2_hud/c_order_buildshieldwall.cpp"
    "tf2_hud/c_order_buildshieldwall.h"
    "tf2_hud/c_order_heal.cpp"
    "tf2_hud/c_order_heal.h"
    "tf2_hud/c_order_killmortarguy.cpp"
    "tf2_hud/c_order_killmortarguy.h"
    "tf2_hud/c_order_mortar_attack.cpp"
    "tf2_hud/c_order_mortar_attack.h"
    "tf2_hud/c_order_player.cpp"
    "tf2_hud/c_order_player.h"
    "tf2_hud/c_order_repair.cpp"
    "tf2_hud/c_order_repair.h"
    "tf2_hud/c_order_resourcepump.cpp"
    "tf2_hud/c_order_resourcepump.h"
    "tf2_hud/c_order_respawnstation.cpp"
    "tf2_hud/c_order_respawnstation.h"
    "tf2_hud/c_order_resupply.cpp"
    "tf2_hud/c_ragdoll_shadow.cpp"
    "tf2_hud/c_resource_chunk.cpp"
    "tf2_hud/c_shield.cpp"
    "tf2_hud/c_shield.h"
    "tf2_hud/c_shield_flat.cpp"
    "tf2_hud/c_tf2rootpanel.cpp"
    "tf2_hud/c_tf2rootpanel.h"
    "tf2_hud/c_tf_basecombatweapon.cpp"
    "tf2_hud/c_tf_basecombatweapon.h"
    "tf2_hud/c_tf_basehint.cpp"
    "tf2_hud/c_tf_basehint.h"
    "tf2_hud/c_tf_flare.cpp"
    "tf2_hud/c_tf_hintmanager.cpp"
    "tf2_hud/c_tf_hintmanager.h"
    "tf2_hud/c_tf_hints.cpp"
    "tf2_hud/c_tf_hints.h"
    "tf2_hud/c_tfplayerlocaldata.h"
    "tf2_hud/c_tfplayerresource.cpp"
    "tf2_hud/c_tfplayerresource.h"
    "tf2_hud/c_tfteam.cpp"
    "tf2_hud/c_tfteam.h"
    "tf2_hud/c_vehicle_battering_ram.cpp"
    "tf2_hud/c_vehicle_flatbed.cpp"
    "tf2_hud/c_vehicle_mortar.cpp"
    "tf2_hud/c_vehicle_motorcycle.cpp"
    "tf2_hud/c_vehicle_siege_tower.cpp"
    "tf2_hud/c_vehicle_tank.cpp"
    "tf2_hud/c_vehicle_tank.h"
    "tf2_hud/c_vehicle_teleport_station.cpp"
    "tf2_hud/c_vehicle_teleport_station.h"
    "tf2_hud/c_vehicle_wagon.cpp"
    "tf2_hud/c_walker_base.cpp"
    "tf2_hud/c_walker_base.h"
    "tf2_hud/c_walker_ministrider.cpp"
    "tf2_hud/c_walker_ministrider.h"
    "tf2_hud/c_walker_strider.cpp"
    "tf2_hud/c_walker_strider.h"
    "tf2_hud/c_weapon__stubs_tf2.cpp"
    "tf2_hud/c_weapon_builder.cpp"
    "tf2_hud/c_weapon_builder.h"
    "tf2_hud/c_weapon_twohandedcontainer.cpp"
    "tf2_hud/clientmode_commander.cpp"
    "tf2_hud/clientmode_commander.h"
    "tf2_hud/clientmode_tfbase.cpp"
    "tf2_hud/clientmode_tfbase.h"
    "tf2_hud/clientmode_tfnormal.cpp"
    "tf2_hud/clientmode_tfnormal.h"
    "tf2_hud/commanderoverlay.cpp"
    "tf2_hud/commanderoverlay.h"
    "tf2_hud/commanderoverlaypanel.cpp"
    "tf2_hud/commanderoverlaypanel.h"
    "tf2_hud/env_objecteffects.cpp"
    "tf2_hud/env_objecteffects.h"
    "tf2_hud/fx_tf2_blood.cpp"
    "tf2_hud/fx_tf2_buildeffects.cpp"
    "tf2_hud/fx_tf2_impacts.cpp"
    "tf2_hud/fx_tf2_tracers.cpp"
    "tf2_hud/ground_line.cpp"
    "tf2_hud/ground_line.h"
    "tf2_hud/hintitembase.cpp"
    "tf2_hud/hintitembase.h"
    "tf2_hud/hintitemobjectbase.cpp"
    "tf2_hud/hintitemobjectbase.h"
    "tf2_hud/hintitemorderbase.cpp"
    "tf2_hud/hintitemorderbase.h"
    "tf2_hud/hud_ammo.cpp"
    "tf2_hud/hud_ammo.h"
    "tf2_hud/hud_commander_statuspanel.cpp"
    "tf2_hud/hud_commander_statuspanel.h"
    "tf2_hud/hud_damageindicator.cpp"
    "tf2_hud/hud_deathnotice.cpp"
    "tf2_hud/hud_emp.cpp"
    "tf2_hud/hud_health.cpp"
    "tf2_hud/hud_minimap.cpp"
    "tf2_hud/hud_minimap.h"
    "tf2_hud/hud_numeric.cpp"
    "tf2_hud/hud_numeric.h"
    "tf2_hud/hud_orders.cpp"
    "tf2_hud/hud_orders.h"
    "tf2_hud/hud_resources.cpp"
    "tf2_hud/hud_target_id.cpp"
    "tf2_hud/hud_targetreticle.cpp"
    "tf2_hud/hud_targetreticle.h"
    "tf2_hud/hud_technologytreedoc.cpp"
    "tf2_hud/hud_technologytreedoc.h"
    "tf2_hud/hud_timer.cpp"
    "tf2_hud/hud_timer.h"
    "tf2_hud/hud_vehicle_role.cpp"
    "tf2_hud/hud_vehicle_role.h"
    "tf2_hud/hud_weaponselection.cpp"
    "tf2_hud/infiltratorcamomaterialproxy.cpp"
    "tf2_hud/itfhintitem.h"
    "tf2_hud/iusesmortarpanel.h"
    "tf2_hud/mapdata.cpp"
    "tf2_hud/mapdata.h"
    "tf2_hud/maxplayers.h"
    "tf2_hud/minimap_players.cpp"
    "tf2_hud/minimap_resourcezone.cpp"
    "tf2_hud/minimap_trace.cpp"
    "tf2_hud/minimap_trace.h"
    "tf2_hud/ObjectBuildAlphaProxy.cpp"
    "tf2_hud/ObjectControlPanel.cpp"
    "tf2_hud/ObjectControlPanel.h"
    "tf2_hud/overlay_orders.cpp"
    "tf2_hud/panel_effects.cpp"
    "tf2_hud/paneleffect.cpp"
    "tf2_hud/paneleffect.h"
    "tf2_hud/playerandobjectenumerator.cpp"
    "tf2_hud/playerandobjectenumerator.h"
    "tf2_hud/playeroverlay.cpp"
    "tf2_hud/playeroverlay.h"
    "tf2_hud/playeroverlayclass.cpp"
    "tf2_hud/playeroverlayclass.h"
    "tf2_hud/playeroverlayhealth.cpp"
    "tf2_hud/playeroverlayhealth.h"
    "tf2_hud/playeroverlayname.cpp"
    "tf2_hud/playeroverlayname.h"
    "tf2_hud/playeroverlayselected.cpp"
    "tf2_hud/playeroverlayselected.h"
    "tf2_hud/playeroverlaysquad.cpp"
    "tf2_hud/playeroverlaysquad.h"
    "tf2_hud/proxy_shield.cpp"
    "tf2_hud/proxy_sunroof.cpp"
    "tf2_hud/ProxyTFPlayer.cpp"
    "tf2_hud/resourcezoneoverlay.cpp"
    "tf2_hud/RespawnWaveVGuiScreen.cpp"
    "tf2_hud/teammaterialproxy.cpp"
    "tf2_hud/tf_clientmode.cpp"
    "tf2_hud/tf_in_main.cpp"
    "tf2_hud/tf_prediction.cpp"
    "tf2_hud/vgui_healthbar.cpp"
    "tf2_hud/vgui_rootpanel_tf2.cpp"
    "tf2_hud/vgui_rotation_slider.cpp"
    "tf2_hud/vgui_rotation_slider.h"
    "tf2_hud/VGuiScreenVehicleBay.cpp"
    "thermalmaterialproxy.cpp"
    "vgui_bitmappanel.cpp"
    "vgui_entityimagepanel.cpp"
    "vgui_entitypanel.cpp"
    "vgui_imagehealthpanel.cpp"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Classes
    "../game_shared/tf2/tfclassdata_shared.cpp"
    "tf2_hud/c_tf_class_commando.cpp"
    "tf2_hud/c_tf_class_commando.h"
    "tf2_hud/c_tf_class_defender.cpp"
    "tf2_hud/c_tf_class_defender.h"
    "tf2_hud/c_tf_class_escort.cpp"
    "tf2_hud/c_tf_class_escort.h"
    "tf2_hud/c_tf_class_infiltrator.cpp"
    "tf2_hud/c_tf_class_infiltrator.h"
    "tf2_hud/c_tf_class_medic.cpp"
    "tf2_hud/c_tf_class_medic.h"
    "tf2_hud/c_tf_class_pyro.cpp"
    "tf2_hud/c_tf_class_pyro.h"
    "tf2_hud/c_tf_class_recon.cpp"
    "tf2_hud/c_tf_class_recon.h"
    "tf2_hud/c_tf_class_sapper.cpp"
    "tf2_hud/c_tf_class_sapper.h"
    "tf2_hud/c_tf_class_sniper.cpp"
    "tf2_hud/c_tf_class_sniper.h"
    "tf2_hud/c_tf_class_support.cpp"
    "tf2_hud/c_tf_class_support.h"
    "tf2_hud/c_tf_playerclass.cpp"
    "tf2_hud/c_tf_playerclass.h"
)
source_group("Source Files\\TF2 DLL\\TF2 Classes" FILES ${Source_Files__TF2_DLL__TF2_Classes})

set(Source_Files__TF2_DLL__TF2_Movement
    "../game_shared/tf2/tf_gamemovement_chooser.cpp"
    "../game_shared/tf2/tf_gamemovement_chooser.h"
    "../game_shared/tf2/tf_gamemovement_commando.cpp"
    "../game_shared/tf2/tf_gamemovement_commando.h"
    "../game_shared/tf2/tf_gamemovement_defender.cpp"
    "../game_shared/tf2/tf_gamemovement_defender.h"
    "../game_shared/tf2/tf_gamemovement_escort.cpp"
    "../game_shared/tf2/tf_gamemovement_escort.h"
    "../game_shared/tf2/tf_gamemovement_infiltrator.cpp"
    "../game_shared/tf2/tf_gamemovement_infiltrator.h"
    "../game_shared/tf2/tf_gamemovement_medic.cpp"
    "../game_shared/tf2/tf_gamemovement_medic.h"
    "../game_shared/tf2/tf_gamemovement_pyro.cpp"
    "../game_shared/tf2/tf_gamemovement_pyro.h"
    "../game_shared/tf2/tf_gamemovement_recon.cpp"
    "../game_shared/tf2/tf_gamemovement_recon.h"
    "../game_shared/tf2/tf_gamemovement_sapper.cpp"
    "../game_shared/tf2/tf_gamemovement_sapper.h"
    "../game_shared/tf2/tf_gamemovement_sniper.cpp"
    "../game_shared/tf2/tf_gamemovement_sniper.h"
    "../game_shared/tf2/tf_gamemovement_support.cpp"
    "../game_shared/tf2/tf_gamemovement_support.h"
    "../game_shared/tf_gamemovement.cpp"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__Temporary_Entities
    "c_basetempentity.cpp"
    "c_effects.cpp"
    "c_impact_effects.cpp"
    "c_movie_explosion.cpp"
    "c_particle_fire.cpp"
    "c_particle_smokegrenade.cpp"
    "c_prop_vehicle.cpp"
    "c_recipientfilter.cpp"
    "c_smoke_trail.cpp"
    "c_smokestack.cpp"
    "c_splash.cpp"
    "c_steamjet.cpp"
    "c_te.cpp"
    "c_te_armorricochet.cpp"
    "c_te_basebeam.cpp"
    "c_te_beamentpoint.cpp"
    "c_te_beaments.cpp"
    "c_te_beamlaser.cpp"
    "c_te_beampoints.cpp"
    "c_te_beamring.cpp"
    "c_te_beamringpoint.cpp"
    "c_te_beamspline.cpp"
    "c_te_bloodsprite.cpp"
    "c_te_bloodstream.cpp"
    "c_te_breakmodel.cpp"
    "c_te_bspdecal.cpp"
    "c_te_bubbles.cpp"
    "c_te_bubbletrail.cpp"
    "c_te_decal.cpp"
    "c_te_dynamiclight.cpp"
    "c_te_effect_dispatch.cpp"
    "c_te_energysplash.cpp"
    "c_te_explosion.cpp"
    "c_te_fizz.cpp"
    "c_te_fogripple.cpp"
    "c_te_footprint.cpp"
    "c_te_glassshatter.cpp"
    "c_te_glowsprite.cpp"
    "c_te_impact.cpp"
    "c_te_killplayerattachments.cpp"
    "c_te_largefunnel.cpp"
    "c_te_legacytempents.cpp"
    "c_te_muzzleflash.cpp"
    "c_te_particlesystem.cpp"
    "c_te_playerdecal.cpp"
    "c_te_showline.cpp"
    "c_te_smoke.cpp"
    "c_te_sparks.cpp"
    "c_te_sprite.cpp"
    "c_te_spritespray.cpp"
    "c_te_textmessage.cpp"
    "c_te_worlddecal.cpp"
    "c_testtraceline.cpp"
    "c_tracer.cpp"
    "fx.cpp"
    "fx_discreetline.cpp"
    "fx_envelope.cpp"
    "fx_line.cpp"
    "fx_sparks.cpp"
    "particlesphererenderer.cpp"
    "smoke_fog_overlay.cpp"
)
source_group("Source Files\\Temporary Entities" FILES ${Source_Files__Temporary_Entities})

set(ALL_FILES
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Classes}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__Temporary_Entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Clients")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "client"
        TARGET_NAME_RELEASE  "client"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Debug"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./cl_dll___Win32_TF2_Release"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "client"
        ARCHIVE_OUTPUT_NAME_RELEASE  "client"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/tf2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../statemachine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/tf2"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/tf2_hud;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/include;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../vgui2/controls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../statemachine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/tf2"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "TF2_CLIENT_DLL;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS;"
            "_MBCS"
        ">"
        "$<$<CONFIG:Release>:"
            "TF2_CLIENT_DLL;"
            "NDEBUG;"
            "NO_STRING_T;"
            "CLIENT_DLL;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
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
            ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT};
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /W4;
                /ZI;
                /GR
            >
            $<$<CONFIG:Release>:
                /O2;
                /Ob2;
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/rope_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/sheetsimulator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/tf_shieldshared.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../game_shared/tf_tacticalmap.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/bitbuf.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/characterset.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/checksum_crc.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/client_class.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/convar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/crtmemdebug.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/dt_recv.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/filesystem_helpers.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/measure_section.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mempool.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/mem_fgets.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/networkvar.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/sentence.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/stringregistry.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/tier0/memoverride.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/utlsymbol.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(../public/vallocator.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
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
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_joystick.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(in_mouse.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        string(CONCAT FILE_CL_OPTIONS
            "$<$<CONFIG:Debug>:"
                "/Y-"
            ">"
            "$<$<CONFIG:Release>:"
                "/Y-"
            ">"
        )
    endif()
    source_file_compile_options(rendertexture.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NODEFAULTLIB:LIBC;
                /NODEFAULTLIB:LIBCMT;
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
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT ".\\..\\..\\tf2\\bin\\client.dll;.\\..\\..\\tf2\\bin\\client.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist .\\..\\..\\tf2\\bin\\client.dll attrib -r .\\..\\..\\tf2\\bin\\client.dll
        COMMAND    $<CONFIG:Debug> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\tf2\\bin
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\client.pdb"
        COMMAND  $<CONFIG:Release> if exist .\\..\\..\\tf2\\bin\\client.dll attrib -r .\\..\\..\\tf2\\bin\\client.dll
        COMMAND  $<CONFIG:Release> copy "${OUTPUT_DIRECTORY}client.dll" .\\..\\..\\tf2\\bin
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\client.pdb"
        COMMENT "Copying to tf2\\bin"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
    game_controls
    tier0
    vstdlib
)

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set(ADDITIONAL_LIBRARY_DEPENDENCIES
        "$<$<CONFIG:Debug>:"
            "winmm"
        ">"
        "$<$<CONFIG:Release>:"
            "winmm"
        ">"
    )
endif()
target_link_libraries(${PROJECT_NAME} PUBLIC "${ADDITIONAL_LIBRARY_DEPENDENCIES}")

if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_link_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../lib/public"
        ">"
    )
endif()

