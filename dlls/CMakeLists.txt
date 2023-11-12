set(PROJECT_NAME server_hl2)

################################################################################
# Source groups
################################################################################
set(Data_files
    "../../bin/base.fgd"
    "../../bin/halflife2.fgd"
)
source_group("Data files" FILES ${Data_files})

set(Header_Files
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/expressionsample.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/npcevent.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/predictioncopy.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/soundenvelope.h"
    "../game_shared/takedamageinfo.h"
    "../game_shared/tf2/vehicle_mortar_shared.h"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.h"
    "../game_shared/vphysics_sound.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_textmessage.h"
    "../public/cmodel.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/coordsize.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivmodelinfo.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/igameevents.h"
    "../public/igamemovement.h"
    "../public/ihandleentity.h"
    "../public/inetworkstringtableserver.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/networkvar.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/saverestoretypes.h"
    "../public/shake.h"
    "../public/soundflags.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/usercmd.h"
    "../public/utldict.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics/vehicles.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/IKeyValuesSystem.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/worldsize.h"
    "base_transmit_proxy.h"
    "basenetworkable.h"
    "basetempentity.h"
    "damagemodifier.h"
    "eventlog.h"
    "fogcontroller.h"
    "globals.h"
    "hl2_dll/Func_Monitor.h"
    "hl2_dll/Point_Camera.h"
    "ilagcompensationmanager.h"
    "logicrelay.h"
    "mapentities.h"
    "modelentities.h"
    "netstatemgr.h"
    "physics_cannister.h"
    "physics_fx.h"
    "physics_impact_damage.h"
    "sendproxy.h"
    "skycamera.h"
    "te_effect_dispatch.h"
    "test_stressentities.h"
    "textstatsmgr.h"
    "tf2_dll/bot_base.h"
    "tf2_dll/mortar_round.h"
    "variant_t.h"
    "winlite.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../common/keyframe/keyframe.cpp"
    "../common/keyframe/keyframe.h"
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ai_activity.h"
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
    "../game_shared/bone_setup.h"
    "../game_shared/choreoactor.cpp"
    "../game_shared/choreoactor.h"
    "../game_shared/choreochannel.cpp"
    "../game_shared/choreochannel.h"
    "../game_shared/choreoevent.cpp"
    "../game_shared/choreoevent.h"
    "../game_shared/choreoscene.cpp"
    "../game_shared/choreoscene.h"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/collisionproperty.h"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamemovement.h"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/ichoreoeventcallback.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/interval.h"
    "../game_shared/iscenetokenprocessor.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/sheetsimulator.h"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/sprite.cpp"
    "../game_shared/sprite.h"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/teamplay_gamerules.cpp"
    "../game_shared/teamplay_gamerules.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.cpp"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse.h"
    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/collisionutils.cpp"
    "../public/collisionutils.h"
    "../public/convar.cpp"
    "../public/convar.h"
    "../public/dt_send.cpp"
    "../public/edict.h"
    "../public/editor_sendcommand.cpp"
    "../public/editor_sendcommand.h"
    "../public/eiface.h"
    "../public/event_flags.h"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/interface.h"
    "../public/ivoiceserver.h"
    "../public/keyvalues.cpp"
    "../public/mathlib.cpp"
    "../public/mathlib.h"
    "../public/measure_section.cpp"
    "../public/measure_section.h"
    "../public/mem_fgets.cpp"
    "../public/mem_fgets.h"
    "../public/mempool.cpp"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.cpp"
    "../public/plane.h"
    "../public/rope_physics.cpp"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/server_class.cpp"
    "../public/server_class.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.cpp"
    "../public/simple_physics.h"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/studio.h"
    "../public/terrainmod.h"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlbuffer.h"
    "../public/utlsymbol.cpp"
    "../public/utlsymbol.h"
    "../public/vmatrix.cpp"
    "../public/vmatrix.h"
    "actanimating.cpp"
    "actanimating.h"
    "ai_activity.cpp"
    "ai_baseactor.cpp"
    "ai_baseactor.h"
    "ai_basehumanoid.cpp"
    "ai_basehumanoid.h"
    "ai_basehumanoid_movement.cpp"
    "ai_basehumanoid_movement.h"
    "ai_basenpc.cpp"
    "ai_basenpc.h"
    "ai_basenpc_flyer.cpp"
    "ai_basenpc_flyer.h"
    "ai_basenpc_flyer_new.cpp"
    "ai_basenpc_flyer_new.h"
    "ai_basenpc_movement.cpp"
    "ai_basenpc_physicsflyer.cpp"
    "ai_basenpc_physicsflyer.h"
    "ai_basenpc_schedule.cpp"
    "ai_basenpc_squad.cpp"
    "ai_behavior.cpp"
    "ai_behavior.h"
    "ai_behavior_assault.cpp"
    "ai_behavior_assault.h"
    "ai_behavior_follow.cpp"
    "ai_behavior_follow.h"
    "ai_behavior_lead.cpp"
    "ai_behavior_lead.h"
    "ai_behavior_standoff.cpp"
    "ai_behavior_standoff.h"
    "ai_component.h"
    "ai_concommands.cpp"
    "ai_condition.cpp"
    "ai_condition.h"
    "AI_Criteria.cpp"
    "AI_Criteria.h"
    "ai_debug.h"
    "ai_default.cpp"
    "ai_default.h"
    "ai_dynamiclink.cpp"
    "ai_dynamiclink.h"
    "ai_goalentity.cpp"
    "ai_goalentity.h"
    "ai_hint.cpp"
    "ai_hint.h"
    "ai_hull.cpp"
    "ai_hull.h"
    "ai_initutils.cpp"
    "ai_initutils.h"
    "AI_Interest_Target.h"
    "ai_link.cpp"
    "ai_link.h"
    "ai_localnavigator.cpp"
    "ai_localnavigator.h"
    "ai_memory.cpp"
    "ai_memory.h"
    "ai_motor.cpp"
    "ai_motor.h"
    "ai_moveprobe.cpp"
    "ai_moveprobe.h"
    "ai_moveshoot.cpp"
    "ai_moveshoot.h"
    "ai_movesolver.cpp"
    "ai_movesolver.h"
    "ai_movetypes.h"
    "ai_namespaces.cpp"
    "ai_namespaces.h"
    "ai_nav_property.cpp"
    "ai_nav_property.h"
    "ai_navgoaltype.h"
    "ai_navigator.cpp"
    "ai_navigator.h"
    "ai_navtype.h"
    "ai_network.cpp"
    "ai_network.h"
    "ai_networkmanager.cpp"
    "ai_networkmanager.h"
    "ai_node.cpp"
    "ai_node.h"
    "ai_npcstate.h"
    "ai_pathfinder.cpp"
    "ai_pathfinder.h"
    "ai_planesolver.cpp"
    "ai_planesolver.h"
    "AI_ResponseSystem.cpp"
    "AI_ResponseSystem.h"
    "ai_route.cpp"
    "ai_route.h"
    "ai_routedist.h"
    "ai_saverestore.cpp"
    "ai_saverestore.h"
    "ai_schedule.cpp"
    "ai_schedule.h"
    "ai_scriptconditions.cpp"
    "ai_scriptconditions.h"
    "ai_senses.cpp"
    "ai_senses.h"
    "ai_speech.cpp"
    "ai_speech.h"
    "ai_squad.cpp"
    "ai_squad.h"
    "ai_squadslot.cpp"
    "ai_squadslot.h"
    "ai_tacticalservices.cpp"
    "ai_tacticalservices.h"
    "ai_task.cpp"
    "ai_task.h"
    "ai_trackpather.cpp"
    "ai_trackpather.h"
    "ai_utils.cpp"
    "ai_utils.h"
    "ai_waypoint.cpp"
    "ai_waypoint.h"
    "animating.cpp"
    "base_transmit_proxy.cpp"
    "baseanimating.h"
    "BaseAnimatingOverlay.cpp"
    "BaseAnimatingOverlay.h"
    "basecombatcharacter.cpp"
    "basecombatcharacter.h"
    "basecombatweapon.cpp"
    "basecombatweapon.h"
    "baseentity.cpp"
    "baseentity.h"
    "baseflex.cpp"
    "baseflex.h"
    "basegrenade_concussion.cpp"
    "basegrenade_contact.cpp"
    "basegrenade_timed.cpp"
    "basenetworkable.cpp"
    "basetoggle.h"
    "baseviewmodel.cpp"
    "baseviewmodel.h"
    "bitstring.cpp"
    "bitstring.h"
    "bmodels.cpp"
    "buttons.cpp"
    "buttons.h"
    "cbase.cpp"
    "cbase.h"
    "client.cpp"
    "client.h"
    "controlentities.cpp"
    "CRagdollMagnet.cpp"
    "cterrainmorph.cpp"
    "damagemodifier.cpp"
    "doors.cpp"
    "doors.h"
    "dynamiclight.cpp"
    "effects.cpp"
    "EffectsServer.cpp"
    "enginecallback.h"
    "entityapi.h"
    "EntityFlame.cpp"
    "entityinput.h"
    "entitylist.cpp"
    "entitylist.h"
    "entitymapdata.h"
    "entityoutput.h"
    "env_entity_maker.cpp"
    "env_screenoverlay.cpp"
    "env_texturetoggle.cpp"
    "env_zoom.cpp"
    "EnvBeam.cpp"
    "EnvFade.cpp"
    "EnvLaser.cpp"
    "EnvLaser.h"
    "EnvMessage.cpp"
    "EnvMessage.h"
    "envmicrophone.cpp"
    "EnvShake.cpp"
    "EnvSpark.cpp"
    "event_tempentity_tester.h"
    "eventlog.cpp"
    "eventqueue.h"
    "explode.cpp"
    "explode.h"
    "filters.cpp"
    "filters.h"
    "fire.cpp"
    "fire.h"
    "fire_smoke.cpp"
    "fire_smoke.h"
    "fogcontroller.cpp"
    "fourwheelvehiclephysics.cpp"
    "fourwheelvehiclephysics.h"
    "func_areaportal.cpp"
    "func_areaportalbase.cpp"
    "func_areaportalbase.h"
    "func_areaportalwindow.cpp"
    "func_areaportalwindow.h"
    "func_break.cpp"
    "func_break.h"
    "func_breakablesurf.cpp"
    "func_breakablesurf.h"
    "func_dust.cpp"
    "func_lod.cpp"
    "func_movelinear.cpp"
    "func_movelinear.h"
    "func_occluder.cpp"
    "func_smokevolume.cpp"
    "game.cpp"
    "game.h"
    "game_ui.cpp"
    "gameinterface.cpp"
    "gameinterface.h"
    "gametrace_dll.cpp"
    "genericactor.cpp"
    "genericmonster.cpp"
    "gib.cpp"
    "gib.h"
    "globals.cpp"
    "globalstate.cpp"
    "globalstate.h"
    "globalstate_private.h"
    "grenadethrown.cpp"
    "grenadethrown.h"
    "guntarget.cpp"
    "h_ai.cpp"
    "h_cycler.cpp"
    "h_export.cpp"
    "hierarchy.cpp"
    "hierarchy.h"
    "init_factory.cpp"
    "init_factory.h"
    "intermission.cpp"
    "iservervehicle.h"
    "item_world.cpp"
    "items.h"
    "lightglow.cpp"
    "lights.cpp"
    "lights.h"
    "locksounds.h"
    "logic_navigation.cpp"
    "logicauto.cpp"
    "logicentities.cpp"
    "logicrelay.cpp"
    "mapentities.cpp"
    "maprules.cpp"
    "maprules.h"
    "message_entity.cpp"
    "modelentities.cpp"
    "monstermaker.cpp"
#    "monstermaker.h"
    "movehelper_server.cpp"
    "movehelper_server.h"
    "movement.cpp"
    "movie_explosion.h"
    "ndebugoverlay.cpp"
    "ndebugoverlay.h"
    "netstatemgr.cpp"
    "networkstringtable_gamedll.h"
    "particle_fire.h"
    "particle_light.cpp"
    "particle_light.h"
    "particle_smokegrenade.h"
    "pathcorner.cpp"
    "phys_controller.cpp"
    "phys_controller.h"
    "physconstraint.cpp"
    "physgun.cpp"
    "physics.cpp"
    "physics.h"
    "physics_bone_follower.cpp"
    "physics_bone_follower.h"
    "physics_cannister.cpp"
    "physics_fx.cpp"
    "physics_impact_damage.cpp"
    "physics_main.cpp"
    "physics_prop_ragdoll.cpp"
    "physics_prop_ragdoll.h"
    "physobj.cpp"
    "physobj.h"
    "plats.cpp"
    "player.cpp"
    "player.h"
    "player_command.cpp"
    "player_command.h"
    "player_lagcompensation.cpp"
    "player_resource.cpp"
    "player_resource.h"
    "playerlocaldata.cpp"
    "playerlocaldata.h"
    "point_playermoveconstraint.cpp"
    "point_template.cpp"
    "point_template.h"
    "pointanglesensor.cpp"
    "PointAngularVelocitySensor.cpp"
    "pointhurt.cpp"
    "pointteleport.cpp"
    "props.cpp"
    "props.h"
    "recipientfilter.cpp"
    "recipientfilter.h"
    "rope.cpp"
    "rope.h"
    "saverestore_gamedll.cpp"
    "sceneentity.cpp"
    "sceneentity.h"
    "scripted.cpp"
    "scripted.h"
    "scriptedtarget.cpp"
    "scriptedtarget.h"
    "sendproxy.cpp"
    "shadowcontrol.cpp"
    "simtimer.cpp"
    "simtimer.h"
    "skycamera.cpp"
    "sound.cpp"
    "soundent.cpp"
    "soundent.h"
    "soundscape.h"
    "splash.cpp"
    "splash.h"
    "subs.cpp"
    "sun.cpp"
    "tanktrain.cpp"
    "te_effect_dispatch.cpp"
    "team.cpp"
    "team.h"
    "team_spawnpoint.cpp"
    "team_spawnpoint.h"
    "TemplateEntities.cpp"
    "TemplateEntities.h"
    "tempmonster.cpp"
    "terrainmodmgr.cpp"
    "terrainmodmgr.h"
    "test_proxytoggle.cpp"
    "test_stressentities.cpp"
    "testfunctions.cpp"
    "testtraceline.cpp"
    "textstatsmgr.cpp"
    "trains.h"
    "triggers.cpp"
    "triggers.h"
    "util.cpp"
    "util.h"
    "variant_t.cpp"
    "vguiscreen.cpp"
    "vguiscreen.h"
    "wcedit.cpp"
    "wcedit.h"
    "world.cpp"
    "world.h"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL2_DLL
    "../game_shared/hl2/basehlcombatweapon_shared.cpp"
    "../game_shared/hl2/hl2_gamerules.cpp"
    "../game_shared/hl2/hl2_gamerules.h"
    "../game_shared/hl2/hl2_usermessages.cpp"
    "../game_shared/hl2_shareddefs.h"
    "../game_shared/hl_gamemovement.cpp"
    "../game_shared/hl_movedata.h"
    "basebludgeonweapon.cpp"
    "basebludgeonweapon.h"
    "hl2_dll/ai_allymanager.cpp"
    "hl2_dll/ai_interactions.h"
    "hl2_dll/ar2_explosion.cpp"
    "hl2_dll/ar2_explosion.h"
    "hl2_dll/basehlcombatweapon.cpp"
    "hl2_dll/cbasehelicopter.cpp"
    "hl2_dll/cbasehelicopter.h"
    "hl2_dll/cbasespriteprojectile.cpp"
    "hl2_dll/cbasespriteprojectile.h"
    "hl2_dll/energy_wave.cpp"
    "hl2_dll/energy_wave.h"
    "hl2_dll/env_speaker.cpp"
    "hl2_dll/extinguisherjet.cpp"
    "hl2_dll/extinguisherjet.h"
    "hl2_dll/Func_Monitor.cpp"
    "hl2_dll/func_recharge.cpp"
    "hl2_dll/func_tank.cpp"
    "hl2_dll/grenade_ar2.cpp"
    "hl2_dll/grenade_ar2.h"
    "hl2_dll/grenade_beam.cpp"
    "hl2_dll/grenade_beam.h"
    "hl2_dll/grenade_brickbat.cpp"
    "hl2_dll/grenade_brickbat.h"
    "hl2_dll/grenade_bugbait.cpp"
    "hl2_dll/grenade_bugbait.h"
    "hl2_dll/grenade_energy.cpp"
    "hl2_dll/grenade_energy.h"
    "hl2_dll/grenade_frag.cpp"
    "hl2_dll/grenade_frag.h"
    "hl2_dll/grenade_homer.cpp"
    "hl2_dll/grenade_homer.h"
    "hl2_dll/grenade_hopwire.cpp"
    "hl2_dll/grenade_molotov.cpp"
    "hl2_dll/grenade_molotov.h"
    "hl2_dll/grenade_pathfollower.cpp"
    "hl2_dll/grenade_pathfollower.h"
    "hl2_dll/grenade_satchel.cpp"
    "hl2_dll/grenade_satchel.h"
    "hl2_dll/grenade_scanner.cpp"
    "hl2_dll/grenade_scanner.h"
    "hl2_dll/grenade_spit.cpp"
    "hl2_dll/grenade_spit.h"
    "hl2_dll/grenade_tripmine.cpp"
    "hl2_dll/grenade_tripmine.h"
    "hl2_dll/grenade_tripwire.cpp"
    "hl2_dll/grenade_tripwire.h"
    "hl2_dll/hl2_client.cpp"
    "hl2_dll/hl2_ents.cpp"
    "hl2_dll/hl2_eventlog.cpp"
    "hl2_dll/hl2_player.cpp"
    "hl2_dll/hl2_player.h"
    "hl2_dll/hl2_playerlocaldata.cpp"
    "hl2_dll/hl2_playerlocaldata.h"
    "hl2_dll/hl_playermove.cpp"
    "hl2_dll/item_ammo.cpp"
    "hl2_dll/item_battery.cpp"
    "hl2_dll/item_healthkit.cpp"
    "hl2_dll/item_suit.cpp"
    "hl2_dll/look_door.cpp"
    "hl2_dll/monster_dummy.cpp"
    "hl2_dll/npc_alyx.cpp"
    "hl2_dll/npc_alyx.h"
    "hl2_dll/npc_antlion.cpp"
    "hl2_dll/npc_antliongrub.cpp"
    "hl2_dll/npc_antliongrub.h"
    "hl2_dll/npc_antlionguard.cpp"
    "hl2_dll/npc_assassin.cpp"
    "hl2_dll/npc_assassin.h"
    "hl2_dll/npc_attackchopper.cpp"
    "hl2_dll/npc_barnacle.cpp"
    "hl2_dll/npc_barnacle.h"
    "hl2_dll/npc_barney.cpp"
    "hl2_dll/npc_BaseZombie.cpp"
    "hl2_dll/npc_BaseZombie.h"
    "hl2_dll/npc_breen.cpp"
    "hl2_dll/npc_bullseye.cpp"
    "hl2_dll/npc_bullseye.h"
    "hl2_dll/npc_bullsquid.cpp"
    "hl2_dll/npc_bullsquid.h"
    "hl2_dll/npc_citizen17.cpp"
    "hl2_dll/npc_citizen17.h"
    "hl2_dll/npc_combine.cpp"
    "hl2_dll/npc_combine.h"
    "hl2_dll/npc_combinecamera.cpp"
    "hl2_dll/npc_combinedropship.cpp"
    "hl2_dll/npc_combinee.cpp"
    "hl2_dll/npc_combinee.h"
    "hl2_dll/npc_combineguard.cpp"
    "hl2_dll/npc_combinegunship.cpp"
    "hl2_dll/npc_combines.cpp"
    "hl2_dll/npc_combines.h"
    "hl2_dll/npc_conscript.cpp"
    "hl2_dll/npc_conscript.h"
    "hl2_dll/npc_crabsynth.cpp"
    "hl2_dll/npc_cranedriver.cpp"
    "hl2_dll/npc_crow.cpp"
    "hl2_dll/npc_eli.cpp"
    "hl2_dll/npc_enemyfinder.cpp"
    "hl2_dll/npc_fastzombie.cpp"
    "hl2_dll/npc_headcrab.cpp"
    "hl2_dll/npc_headcrab.h"
    "hl2_dll/npc_houndeye.cpp"
    "hl2_dll/npc_houndeye.h"
    "hl2_dll/npc_hydra.cpp"
    "hl2_dll/npc_hydra.h"
    "hl2_dll/npc_ichthyosaur.cpp"
    "hl2_dll/npc_kleiner.cpp"
    "hl2_dll/npc_launcher.cpp"
    "hl2_dll/npc_lightstalk.cpp"
    "hl2_dll/npc_lightstalk.h"
    "hl2_dll/npc_manhack.cpp"
    "hl2_dll/npc_manhack.h"
    "hl2_dll/npc_metropolice.cpp"
    "hl2_dll/npc_metropolice.h"
    "hl2_dll/npc_missiledefense.cpp"
    "hl2_dll/npc_monk.cpp"
    "hl2_dll/npc_mortarsynth.cpp"
    "hl2_dll/npc_mortarsynth.h"
    "hl2_dll/npc_mossman.cpp"
    "hl2_dll/npc_odell.cpp"
    "hl2_dll/npc_odell.h"
    "hl2_dll/npc_PoisonZombie.cpp"
    "hl2_dll/npc_roller.cpp"
    "hl2_dll/npc_roller.h"
    "hl2_dll/npc_rollerbuddy.cpp"
    "hl2_dll/npc_rollerbuddy.h"
    "hl2_dll/npc_rollerbull.cpp"
    "hl2_dll/npc_rollerdozer.cpp"
    "hl2_dll/npc_rollermine.cpp"
    "hl2_dll/npc_rollerturret.cpp"
    "hl2_dll/npc_scanner.cpp"
    "hl2_dll/npc_spotlight.cpp"
    "hl2_dll/npc_sscanner.cpp"
    "hl2_dll/npc_sscanner.h"
    "hl2_dll/npc_sscanner_beam.cpp"
    "hl2_dll/npc_sscanner_beam.h"
    "hl2_dll/npc_stalker.cpp"
    "hl2_dll/npc_stalker.h"
    "hl2_dll/npc_strider.cpp"
    "hl2_dll/npc_turret_ceiling.cpp"
    "hl2_dll/npc_turret_floor.cpp"
    "hl2_dll/npc_vehicledriver.cpp"
    "hl2_dll/npc_vortigaunt.cpp"
    "hl2_dll/npc_vortigaunt.h"
    "hl2_dll/npc_wscanner.cpp"
    "hl2_dll/npc_wscanner.h"
    "hl2_dll/npc_zombie.cpp"
    "hl2_dll/player_control.cpp"
    "hl2_dll/player_control.h"
    "hl2_dll/player_manhack.cpp"
    "hl2_dll/player_missile.cpp"
    "hl2_dll/point_apc_controller.cpp"
    "hl2_dll/Point_Camera.cpp"
    "hl2_dll/proto_sniper.cpp"
    "hl2_dll/rotorwash.h"
    "hl2_dll/scanner_shield.cpp"
    "hl2_dll/scanner_shield.h"
    "hl2_dll/spotlightend.cpp"
    "hl2_dll/spotlightend.h"
    "hl2_dll/vehicle_airboat.cpp"
    "hl2_dll/vehicle_apc.cpp"
    "hl2_dll/vehicle_base.cpp"
    "hl2_dll/vehicle_baseserver.cpp"
    "hl2_dll/vehicle_chopper.cpp"
    "hl2_dll/vehicle_crane.cpp"
    "hl2_dll/vehicle_jeep.cpp"
    "hl2_dll/WaterLODControl.cpp"
    "hl2_dll/weapon_ar1.cpp"
    "hl2_dll/weapon_ar2.cpp"
    "hl2_dll/weapon_ar2.h"
    "hl2_dll/weapon_binoculars.cpp"
    "hl2_dll/weapon_brickbat.cpp"
    "hl2_dll/weapon_brickbat.h"
    "hl2_dll/weapon_bugbait.cpp"
    "hl2_dll/weapon_cguard.cpp"
    "hl2_dll/weapon_crowbar.cpp"
    "hl2_dll/weapon_extinguisher.cpp"
    "hl2_dll/weapon_flaregun.cpp"
    "hl2_dll/weapon_flaregun.h"
    "hl2_dll/weapon_frag.cpp"
    "hl2_dll/weapon_gauss.cpp"
    "hl2_dll/weapon_gauss.h"
    "hl2_dll/weapon_hgm1.cpp"
    "hl2_dll/weapon_hopwire.cpp"
    "hl2_dll/weapon_iceaxe.cpp"
    "hl2_dll/weapon_immolator.cpp"
    "hl2_dll/weapon_irifle.cpp"
    "hl2_dll/weapon_manhack.cpp"
    "hl2_dll/weapon_molotov.cpp"
    "hl2_dll/weapon_molotov.h"
    "hl2_dll/weapon_physcannon.cpp"
    "hl2_dll/weapon_pistol.cpp"
    "hl2_dll/weapon_rollerwand.cpp"
    "hl2_dll/weapon_rpg.cpp"
    "hl2_dll/weapon_rpg.h"
    "hl2_dll/weapon_shotgun.cpp"
    "hl2_dll/weapon_slam.cpp"
    "hl2_dll/weapon_slam.h"
    "hl2_dll/weapon_smg1.cpp"
    "hl2_dll/weapon_smg2.cpp"
    "hl2_dll/weapon_sniperrifle.cpp"
    "hl2_dll/weapon_stickylauncher.cpp"
    "hl2_dll/weapon_stunstick.cpp"
    "hl2_dll/weapon_thumper.cpp"
    "hl2_dll/weapon_tripwire.cpp"
    "hl2_dll/weapon_tripwire.h"
    "npc_leader.cpp"
    "npc_leader.h"
    "npc_talker.cpp"
    "npc_talker.h"
    "vehicle_base.h"
    "weapon_cubemap.cpp"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/physics_shared.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tf2/baseobject_shared.h"
    "../game_shared/tf2/basetfvehicle.h"
    "../game_shared/tf2/env_laserdesignation.h"
    "../game_shared/tf2/ihasbuildpoints.h"
    "../game_shared/tf2/tf_obj_base_manned_gun.h"
    "../game_shared/tf2/tf_obj_manned_plasmagun_shared.h"
    "../game_shared/tf2/tf_playeranimstate.h"
    "../game_shared/touchlink.h"
    "BasePropDoor.h"
    "cplane.h"
    "CRagdollMagnet.h"
    "EntityFlame.h"
    "envmicrophone.h"
    "h_cycler.h"
    #"hl1_dll/hl1_weapon_handgrenade.h"
    "hl2_dll/basehlcombatweapon.h"
    "hl2_dll/grenade_hopwire.h"
    "hl2_dll/npc_vehicledriver.h"
    "hl2_dll/vehicle_crane.h"
    "hl2_dll/weapon_physcannon.h"
    "tf2_dll/tf_func_construction_yard.h"
    "tf2_dll/tf_func_mass_teleport.h"
    "tf2_dll/tf_obj_armor_upgrade.h"
    "tf2_dll/tf_obj_barbed_wire.h"
    "tf2_dll/tf_obj_buff_station.h"
    "tf2_dll/tf_obj_bunker.h"
    "tf2_dll/tf_obj_manned_missilelauncher.h"
    "tf2_dll/tf_obj_mcv_selection_panel.h"
    "tf2_dll/tf_obj_sandbag_bunker.h"
    "tf2_dll/tf_vehicle_tank.h"
    "tf2_dll/tf_vehicle_teleport_station.h"
    "tf2_dll/tf_walker_base.h"
    "tf2_dll/tf_walker_ministrider.h"
    "tf2_dll/tf_walker_strider.h"
    "vehicle_sounds.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Movement
    "../game_shared/tf2/tf_gamemovement_sapper.h"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__temporary_entities
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/usermessages.cpp"
    "basetempentity.cpp"
    "cplane.cpp"
    "event_tempentity_tester.cpp"
    "hl2_dll/antlion_dust.cpp"
    "hl2_dll/antlion_dust.h"
    "hl2_dll/assassin_smoke.cpp"
    "hl2_dll/assassin_smoke.h"
    "hl2_dll/rotorwash.cpp"
    "movie_explosion.cpp"
    "particle_fire.cpp"
    "particle_smokegrenade.cpp"
    "plasma.cpp"
    "plasma.h"
    "smoke_trail.cpp"
    "smoke_trail.h"
    "smokestack.cpp"
    "smokestack.h"
    "steamjet.cpp"
    "steamjet.h"
    "te.cpp"
    "te.h"
    "te_armorricochet.cpp"
    "te_basebeam.cpp"
    "te_basebeam.h"
    "te_beamentpoint.cpp"
    "te_beaments.cpp"
    "te_beamlaser.cpp"
    "te_beampoints.cpp"
    "te_beamring.cpp"
    "te_beamringpoint.cpp"
    "te_beamspline.cpp"
    "te_bloodsprite.cpp"
    "te_bloodstream.cpp"
    "te_breakmodel.cpp"
    "te_bspdecal.cpp"
    "te_bubbles.cpp"
    "te_bubbletrail.cpp"
    "te_decal.cpp"
    "te_dynamiclight.cpp"
    "te_energysplash.cpp"
    "te_explosion.cpp"
    "te_fizz.cpp"
    "te_fogripple.cpp"
    "te_footprintdecal.cpp"
    "te_glassshatter.cpp"
    "te_glowsprite.cpp"
    "te_impact.cpp"
    "te_killplayerattachments.cpp"
    "te_largefunnel.cpp"
    "te_muzzleflash.cpp"
    "te_particlesystem.cpp"
    "te_particlesystem.h"
    "te_playerdecal.cpp"
    "te_showline.cpp"
    "te_smoke.cpp"
    "te_sparks.cpp"
    "te_sprite.cpp"
    "te_spritespray.cpp"
    "te_textmessage.cpp"
    "te_worlddecal.cpp"
)
source_group("Source Files\\temporary entities" FILES ${Source_Files__temporary_entities})

set(ALL_FILES
    ${Data_files}
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__temporary_entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Servers")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "server"
        TARGET_NAME_RELEASE  "server"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_hl2"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_hl2"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hl2"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hl2"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "server"
        ARCHIVE_OUTPUT_NAME_RELEASE  "server"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "HL2_DLL;"
            "USES_SAVERESTORE;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "HL2_DLL;"
            "USES_SAVERESTORE;"
            "NDEBUG;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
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
    source_file_compile_options(../common/keyframe/keyframe.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoactor.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreochannel.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoevent.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoscene.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/dt_send.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/editor_sendcommand.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/keyvalues.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/server_class.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(h_export.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(init_factory.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(mapentities.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(sendproxy.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(textstatsmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\hl2\\bin\\server.dll;..\\..\\hl2\\bin\\server.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\hl2\\bin\\server.dll attrib -r ..\\..\\hl2\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\hl2\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\server.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\hl2\\bin\\server.dll attrib -r ..\\..\\hl2\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\hl2\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl2\\bin\\server.pdb"
        COMMENT "Copying to HL2"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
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



























set(PROJECT_NAME server_hl1)

################################################################################
# Source groups
################################################################################
set(Data_files
#    "../../bin/base.fgd"
#    "../../bin/halflife1.fgd"
)
source_group("Data files" FILES ${Data_files})

set(Header_Files
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/expressionsample.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/npcevent.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/predictioncopy.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/soundenvelope.h"
    "../game_shared/takedamageinfo.h"
    "../game_shared/tf2/vehicle_mortar_shared.h"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.h"
    "../game_shared/vphysics_sound.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_textmessage.h"
    "../public/cmodel.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/coordsize.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivmodelinfo.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/igameevents.h"
    "../public/igamemovement.h"
    "../public/ihandleentity.h"
    "../public/inetworkstringtableserver.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/networkvar.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/saverestoretypes.h"
    "../public/shake.h"
    "../public/soundflags.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/usercmd.h"
    "../public/utldict.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics/vehicles.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/IKeyValuesSystem.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/worldsize.h"
    "base_transmit_proxy.h"
    "basenetworkable.h"
    "basetempentity.h"
    "damagemodifier.h"
    "eventlog.h"
    "fogcontroller.h"
    "globals.h"
    "hl2_dll/Func_Monitor.h"
    "hl2_dll/Point_Camera.h"
    "ilagcompensationmanager.h"
    "logicrelay.h"
    "mapentities.h"
    "modelentities.h"
    "netstatemgr.h"
    "physics_cannister.h"
    "physics_fx.h"
    "physics_impact_damage.h"
    "sendproxy.h"
    "skycamera.h"
    "te_effect_dispatch.h"
    "test_stressentities.h"
    "textstatsmgr.h"
    "tf2_dll/bot_base.h"
    "tf2_dll/mortar_round.h"
    "variant_t.h"
    "winlite.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../common/keyframe/keyframe.cpp"
    "../common/keyframe/keyframe.h"
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ai_activity.h"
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
    "../game_shared/bone_setup.h"
    "../game_shared/choreoactor.cpp"
    "../game_shared/choreoactor.h"
    "../game_shared/choreochannel.cpp"
    "../game_shared/choreochannel.h"
    "../game_shared/choreoevent.cpp"
    "../game_shared/choreoevent.h"
    "../game_shared/choreoscene.cpp"
    "../game_shared/choreoscene.h"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/collisionproperty.h"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamemovement.h"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/ichoreoeventcallback.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/interval.h"
    "../game_shared/iscenetokenprocessor.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/sheetsimulator.h"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/sprite.cpp"
    "../game_shared/sprite.h"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/teamplay_gamerules.cpp"
    "../game_shared/teamplay_gamerules.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.cpp"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse.h"
    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/collisionutils.cpp"
    "../public/collisionutils.h"
    "../public/convar.cpp"
    "../public/convar.h"
    "../public/dt_send.cpp"
    "../public/edict.h"
    "../public/editor_sendcommand.cpp"
    "../public/editor_sendcommand.h"
    "../public/eiface.h"
    "../public/event_flags.h"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/interface.h"
    "../public/ivoiceserver.h"
    "../public/keyvalues.cpp"
    "../public/mathlib.cpp"
    "../public/mathlib.h"
    "../public/measure_section.cpp"
    "../public/measure_section.h"
    "../public/mem_fgets.cpp"
    "../public/mem_fgets.h"
    "../public/mempool.cpp"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.cpp"
    "../public/plane.h"
    "../public/rope_physics.cpp"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/server_class.cpp"
    "../public/server_class.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.cpp"
    "../public/simple_physics.h"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/studio.h"
    "../public/terrainmod.h"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlbuffer.h"
    "../public/utlsymbol.cpp"
    "../public/utlsymbol.h"
    "../public/vmatrix.cpp"
    "../public/vmatrix.h"
    "actanimating.cpp"
    "actanimating.h"
    "ai_activity.cpp"
    "ai_baseactor.cpp"
    "ai_baseactor.h"
    "ai_basehumanoid.cpp"
    "ai_basehumanoid.h"
    "ai_basehumanoid_movement.cpp"
    "ai_basehumanoid_movement.h"
    "ai_basenpc.cpp"
    "ai_basenpc.h"
    "ai_basenpc_flyer.cpp"
    "ai_basenpc_flyer.h"
    "ai_basenpc_flyer_new.cpp"
    "ai_basenpc_flyer_new.h"
    "ai_basenpc_movement.cpp"
    "ai_basenpc_physicsflyer.cpp"
    "ai_basenpc_physicsflyer.h"
    "ai_basenpc_schedule.cpp"
    "ai_basenpc_squad.cpp"
    "ai_behavior.cpp"
    "ai_behavior.h"
    "ai_behavior_assault.cpp"
    "ai_behavior_assault.h"
    "ai_behavior_follow.cpp"
    "ai_behavior_follow.h"
    "ai_behavior_lead.cpp"
    "ai_behavior_lead.h"
    "ai_behavior_standoff.cpp"
    "ai_behavior_standoff.h"
    "ai_component.h"
    "ai_concommands.cpp"
    "ai_condition.cpp"
    "ai_condition.h"
    "AI_Criteria.cpp"
    "AI_Criteria.h"
    "ai_debug.h"
    "ai_default.cpp"
    "ai_default.h"
    "ai_dynamiclink.cpp"
    "ai_dynamiclink.h"
    "ai_goalentity.cpp"
    "ai_goalentity.h"
    "ai_hint.cpp"
    "ai_hint.h"
    "ai_hull.cpp"
    "ai_hull.h"
    "ai_initutils.cpp"
    "ai_initutils.h"
    "AI_Interest_Target.h"
    "ai_link.cpp"
    "ai_link.h"
    "ai_localnavigator.cpp"
    "ai_localnavigator.h"
    "ai_memory.cpp"
    "ai_memory.h"
    "ai_motor.cpp"
    "ai_motor.h"
    "ai_moveprobe.cpp"
    "ai_moveprobe.h"
    "ai_moveshoot.cpp"
    "ai_moveshoot.h"
    "ai_movesolver.cpp"
    "ai_movesolver.h"
    "ai_movetypes.h"
    "ai_namespaces.cpp"
    "ai_namespaces.h"
    "ai_nav_property.cpp"
    "ai_nav_property.h"
    "ai_navgoaltype.h"
    "ai_navigator.cpp"
    "ai_navigator.h"
    "ai_navtype.h"
    "ai_network.cpp"
    "ai_network.h"
    "ai_networkmanager.cpp"
    "ai_networkmanager.h"
    "ai_node.cpp"
    "ai_node.h"
    "ai_npcstate.h"
    "ai_pathfinder.cpp"
    "ai_pathfinder.h"
    "ai_planesolver.cpp"
    "ai_planesolver.h"
    "AI_ResponseSystem.cpp"
    "AI_ResponseSystem.h"
    "ai_route.cpp"
    "ai_route.h"
    "ai_routedist.h"
    "ai_saverestore.cpp"
    "ai_saverestore.h"
    "ai_schedule.cpp"
    "ai_schedule.h"
    "ai_scriptconditions.cpp"
    "ai_scriptconditions.h"
    "ai_senses.cpp"
    "ai_senses.h"
    "ai_speech.cpp"
    "ai_speech.h"
    "ai_squad.cpp"
    "ai_squad.h"
    "ai_squadslot.cpp"
    "ai_squadslot.h"
    "ai_tacticalservices.cpp"
    "ai_tacticalservices.h"
    "ai_task.cpp"
    "ai_task.h"
    "ai_trackpather.cpp"
    "ai_trackpather.h"
    "ai_utils.cpp"
    "ai_utils.h"
    "ai_waypoint.cpp"
    "ai_waypoint.h"
    "animating.cpp"
    "base_transmit_proxy.cpp"
    "baseanimating.h"
    "BaseAnimatingOverlay.cpp"
    "BaseAnimatingOverlay.h"
    "basecombatcharacter.cpp"
    "basecombatcharacter.h"
    "basecombatweapon.cpp"
    "basecombatweapon.h"
    "baseentity.cpp"
    "baseentity.h"
    "baseflex.cpp"
    "baseflex.h"
    "basegrenade_concussion.cpp"
    "basegrenade_contact.cpp"
    "basegrenade_timed.cpp"
    "basenetworkable.cpp"
    "basetoggle.h"
    "baseviewmodel.cpp"
    "baseviewmodel.h"
    "bitstring.cpp"
    "bitstring.h"
    "bmodels.cpp"
    "buttons.cpp"
    "buttons.h"
    "cbase.cpp"
    "cbase.h"
    "client.cpp"
    "client.h"
    "controlentities.cpp"
    "CRagdollMagnet.cpp"
    "cterrainmorph.cpp"
    "damagemodifier.cpp"
    "doors.cpp"
    "doors.h"
    "dynamiclight.cpp"
    "effects.cpp"
    "EffectsServer.cpp"
    "enginecallback.h"
    "entityapi.h"
    "EntityFlame.cpp"
    "entityinput.h"
    "entitylist.cpp"
    "entitylist.h"
    "entitymapdata.h"
    "entityoutput.h"
    "env_entity_maker.cpp"
    "env_screenoverlay.cpp"
    "env_texturetoggle.cpp"
    "env_zoom.cpp"
    "EnvBeam.cpp"
    "EnvFade.cpp"
    "EnvLaser.cpp"
    "EnvLaser.h"
    "EnvMessage.cpp"
    "EnvMessage.h"
    "envmicrophone.cpp"
    "EnvShake.cpp"
    "EnvSpark.cpp"
    "event_tempentity_tester.h"
    "eventlog.cpp"
    "eventqueue.h"
    "explode.cpp"
    "explode.h"
    "filters.cpp"
    "filters.h"
    "fire.cpp"
    "fire.h"
    "fire_smoke.cpp"
    "fire_smoke.h"
    "fogcontroller.cpp"
    "fourwheelvehiclephysics.cpp"
    "fourwheelvehiclephysics.h"
    "func_areaportal.cpp"
    "func_areaportalbase.cpp"
    "func_areaportalbase.h"
    "func_areaportalwindow.cpp"
    "func_areaportalwindow.h"
    "func_break.cpp"
    "func_break.h"
    "func_breakablesurf.cpp"
    "func_breakablesurf.h"
    "func_dust.cpp"
    "func_lod.cpp"
    "func_movelinear.cpp"
    "func_movelinear.h"
    "func_occluder.cpp"
    "func_smokevolume.cpp"
    "game.cpp"
    "game.h"
    "game_ui.cpp"
    "gameinterface.cpp"
    "gameinterface.h"
    "gametrace_dll.cpp"
    "genericactor.cpp"
    "genericmonster.cpp"
    "gib.cpp"
    "gib.h"
    "globals.cpp"
    "globalstate.cpp"
    "globalstate.h"
    "globalstate_private.h"
    "grenadethrown.cpp"
    "grenadethrown.h"
    "guntarget.cpp"
    "h_ai.cpp"
    "h_cycler.cpp"
    "h_export.cpp"
    "hierarchy.cpp"
    "hierarchy.h"
    "init_factory.cpp"
    "init_factory.h"
    "intermission.cpp"
    "iservervehicle.h"
    "item_world.cpp"
    "items.h"
    "lightglow.cpp"
    "lights.cpp"
    "lights.h"
    "locksounds.h"
    "logic_navigation.cpp"
    "logicauto.cpp"
    "logicentities.cpp"
    "logicrelay.cpp"
    "mapentities.cpp"
    "maprules.cpp"
    "maprules.h"
    "message_entity.cpp"
    "modelentities.cpp"
    "movehelper_server.cpp"
    "movehelper_server.h"
    "movement.cpp"
    "movie_explosion.h"
    "ndebugoverlay.cpp"
    "ndebugoverlay.h"
    "netstatemgr.cpp"
    "networkstringtable_gamedll.h"
    "particle_fire.h"
    "particle_light.cpp"
    "particle_light.h"
    "particle_smokegrenade.h"
    "pathcorner.cpp"
    "phys_controller.cpp"
    "phys_controller.h"
    "physconstraint.cpp"
    "physgun.cpp"
    "physics.cpp"
    "physics.h"
    "physics_bone_follower.cpp"
    "physics_cannister.cpp"
    "physics_fx.cpp"
    "physics_impact_damage.cpp"
    "physics_main.cpp"
    "physics_prop_ragdoll.cpp"
    "physics_prop_ragdoll.h"
    "physobj.cpp"
    "physobj.h"
    "plats.cpp"
    "player.cpp"
    "player.h"
    "player_command.cpp"
    "player_command.h"
    "player_lagcompensation.cpp"
    "player_resource.cpp"
    "player_resource.h"
    "playerlocaldata.cpp"
    "playerlocaldata.h"
    "point_playermoveconstraint.cpp"
    "point_template.cpp"
    "point_template.h"
    "pointanglesensor.cpp"
    "PointAngularVelocitySensor.cpp"
    "pointhurt.cpp"
    "pointteleport.cpp"
    "props.cpp"
    "props.h"
    "recipientfilter.cpp"
    "recipientfilter.h"
    "rope.cpp"
    "rope.h"
    "saverestore_gamedll.cpp"
    "sceneentity.cpp"
    "sceneentity.h"
    "scripted.cpp"
    "scripted.h"
    "scriptedtarget.cpp"
    "scriptedtarget.h"
    "sendproxy.cpp"
    "shadowcontrol.cpp"
    "simtimer.cpp"
    "simtimer.h"
    "skycamera.cpp"
    "sound.cpp"
    "soundent.cpp"
    "soundent.h"
    "soundscape.h"
    "splash.cpp"
    "splash.h"
    "subs.cpp"
    "sun.cpp"
    "tanktrain.cpp"
    "te_effect_dispatch.cpp"
    "team.cpp"
    "team.h"
    "team_spawnpoint.cpp"
    "team_spawnpoint.h"
    "TemplateEntities.cpp"
    "TemplateEntities.h"
    "tempmonster.cpp"
    "terrainmodmgr.cpp"
    "terrainmodmgr.h"
    "test_proxytoggle.cpp"
    "test_stressentities.cpp"
    "testfunctions.cpp"
    "testtraceline.cpp"
    "textstatsmgr.cpp"
    "trains.h"
    "triggers.cpp"
    "triggers.h"
    "util.cpp"
    "util.h"
    "variant_t.cpp"
    "vguiscreen.cpp"
    "vguiscreen.h"
    "wcedit.cpp"
    "wcedit.h"
    "world.cpp"
    "world.h"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL1_DLL
    "../game_shared/hl1/hl1_basecombatweapon_shared.cpp"
    "../game_shared/hl1/hl1_basecombatweapon_shared.h"
    "../game_shared/hl1/hl1_gamemovement.cpp"
    "../game_shared/hl1/hl1_gamemovement.h"
    "../game_shared/hl1/hl1_gamerules.cpp"
    "../game_shared/hl1/hl1_gamerules.h"
    "../game_shared/hl1/hl1_player_shared.h"
    "../game_shared/hl1/hl1_usermessages.cpp"
    "hl1_CBaseHelicopter.h"
    "hl1_dll/hl1_ai_basenpc.cpp"
    "hl1_dll/hl1_ai_basenpc.h"
    "hl1_dll/hl1_basecombatweapon.cpp"
    "hl1_dll/hl1_basegrenade.cpp"
    "hl1_dll/hl1_basegrenade.h"
    "hl1_dll/hl1_client.cpp"
    "hl1_dll/hl1_ents.cpp"
    "hl1_dll/hl1_ents.h"
    "hl1_dll/hl1_env_speaker.cpp"
    "hl1_dll/hl1_eventlog.cpp"
    "hl1_dll/hl1_func_recharge.cpp"
    "hl1_dll/hl1_func_tank.cpp"
    "hl1_dll/hl1_grenade_mp5.cpp"
    "hl1_dll/hl1_grenade_mp5.h"
    "hl1_dll/hl1_grenade_spit.cpp"
    "hl1_dll/hl1_grenade_spit.h"
    "hl1_dll/hl1_item_ammo.cpp"
    "hl1_dll/hl1_item_battery.cpp"
    "hl1_dll/hl1_item_healthkit.cpp"
    "hl1_dll/hl1_item_longjump.cpp"
    "hl1_dll/hl1_item_suit.cpp"
    "hl1_dll/hl1_items.cpp"
    "hl1_dll/hl1_items.h"
    "hl1_dll/hl1_monstermaker.cpp"
    "hl1_dll/hl1_monstermaker.h"
    "hl1_dll/hl1_npc_aflock.cpp"
    "hl1_dll/hl1_npc_agrunt.cpp"
    "hl1_dll/hl1_npc_apache.cpp"
    "hl1_dll/hl1_npc_barnacle.cpp"
    "hl1_dll/hl1_npc_barnacle.h"
    "hl1_dll/hl1_npc_barney.cpp"
    "hl1_dll/hl1_npc_barney.h"
    "hl1_dll/hl1_npc_bigmomma.cpp"
    "hl1_dll/hl1_npc_bloater.cpp"
    "hl1_dll/hl1_npc_bullsquid.cpp"
    "hl1_dll/hl1_npc_bullsquid.h"
    "hl1_dll/hl1_npc_controller.cpp"
    "hl1_dll/hl1_npc_gargantua.cpp"
    "hl1_dll/hl1_npc_gargantua.h"
    "hl1_dll/hl1_npc_gman.cpp"
    "hl1_dll/hl1_npc_hassassin.cpp"
    "hl1_dll/hl1_npc_headcrab.cpp"
    "hl1_dll/hl1_npc_headcrab.h"
    "hl1_dll/hl1_npc_hgrunt.cpp"
    "hl1_dll/hl1_npc_hgrunt.h"
    "hl1_dll/hl1_npc_hornet.cpp"
    "hl1_dll/hl1_npc_hornet.h"
    "hl1_dll/hl1_npc_houndeye.cpp"
    "hl1_dll/hl1_npc_houndeye.h"
    "hl1_dll/hl1_npc_ichthyosaur.cpp"
    "hl1_dll/hl1_npc_ichthyosaur.h"
    "hl1_dll/hl1_npc_leech.cpp"
    "hl1_dll/hl1_npc_nihilanth.cpp"
    "hl1_dll/hl1_npc_osprey.cpp"
    "hl1_dll/hl1_npc_roach.cpp"
    "hl1_dll/hl1_npc_scientist.cpp"
    "hl1_dll/hl1_npc_scientist.h"
    "hl1_dll/hl1_npc_snark.cpp"
    "hl1_dll/hl1_npc_snark.h"
    "hl1_dll/hl1_npc_talker.cpp"
    "hl1_dll/hl1_npc_talker.h"
    "hl1_dll/hl1_npc_tentacle.cpp"
    "hl1_dll/hl1_npc_turret.cpp"
    "hl1_dll/hl1_npc_vortigaunt.cpp"
    "hl1_dll/hl1_npc_vortigaunt.h"
    "hl1_dll/hl1_npc_zombie.cpp"
    "hl1_dll/hl1_npc_zombie.h"
    "hl1_dll/hl1_player.cpp"
    "hl1_dll/hl1_player.h"
    "hl1_dll/hl1_te_beamfollow.cpp"
    "hl1_dll/hl1_te_boltstick.cpp"
    "hl1_dll/hl1_weapon_357.cpp"
    "hl1_dll/hl1_weapon_crossbow.cpp"
    "hl1_dll/hl1_weapon_crowbar.cpp"
    "hl1_dll/hl1_weapon_egon.cpp"
    "hl1_dll/hl1_weapon_gauss.cpp"
    "hl1_dll/hl1_weapon_glock.cpp"
    "hl1_dll/hl1_weapon_handgrenade.cpp"
    "hl1_dll/hl1_weapon_hornetgun.cpp"
    "hl1_dll/hl1_weapon_mp5.cpp"
    "hl1_dll/hl1_weapon_mp5.h"
    "hl1_dll/hl1_weapon_rpg.cpp"
    "hl1_dll/hl1_weapon_rpg.h"
    "hl1_dll/hl1_weapon_satchel.cpp"
    "hl1_dll/hl1_weapon_satchel.h"
    "hl1_dll/hl1_weapon_shotgun.cpp"
    "hl1_dll/hl1_weapon_snark.cpp"
    "hl1_dll/hl1_weapon_tripmine.cpp"
    "hl1_dll/hl1_weaponbox.cpp"
)
source_group("Source Files\\HL1 DLL" FILES ${Source_Files__HL1_DLL})

set(Source_Files__HL2_DLL
    "../game_shared/hl2_shareddefs.h"
    "../game_shared/hl_movedata.h"
    "hl2_dll/ai_allymanager.cpp"
    "hl2_dll/ai_interactions.h"
    "hl2_dll/cbasehelicopter.h"
    "hl2_dll/cbasespriteprojectile.cpp"
    "hl2_dll/cbasespriteprojectile.h"
    "hl2_dll/energy_wave.cpp"
    "hl2_dll/energy_wave.h"
    "hl2_dll/Func_Monitor.cpp"
    "hl2_dll/grenade_beam.cpp"
    "hl2_dll/grenade_beam.h"
    "hl2_dll/grenade_homer.cpp"
    "hl2_dll/hl_playermove.cpp"
    "hl2_dll/look_door.cpp"
    "hl2_dll/monster_dummy.cpp"
    "hl2_dll/player_control.cpp"
    "hl2_dll/player_control.h"
    "hl2_dll/Point_Camera.cpp"
    "hl2_dll/rotorwash.h"
    "hl2_dll/WaterLODControl.cpp"
    "npc_talker.cpp"
    "npc_talker.h"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/physics_shared.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tf2/tf_playeranimstate.h"
    "BasePropDoor.h"
    "cplane.h"
    "envmicrophone.h"
    #"hl1_dll/hl1_weapon_handgrenade.h"
    "hl2_dll/grenade_hopwire.h"
    "hl2_dll/npc_vehicledriver.h"
    "hl2_dll/vehicle_crane.h"
    "hl2_dll/weapon_physcannon.h"
    "tf2_dll/tf_obj_mcv_selection_panel.h"
    "tf2_dll/tf_walker_base.h"
    "tf2_dll/tf_walker_ministrider.h"
    "tf2_dll/tf_walker_strider.h"
    "vehicle_sounds.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__temporary_entities
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/usermessages.cpp"
    "basetempentity.cpp"
    "cplane.cpp"
    "event_tempentity_tester.cpp"
    "hl2_dll/antlion_dust.cpp"
    "hl2_dll/antlion_dust.h"
    "hl2_dll/assassin_smoke.cpp"
    "hl2_dll/assassin_smoke.h"
    "hl2_dll/rotorwash.cpp"
    "movie_explosion.cpp"
    "particle_fire.cpp"
    "particle_smokegrenade.cpp"
    "plasma.cpp"
    "plasma.h"
    "smoke_trail.cpp"
    "smoke_trail.h"
    "smokestack.cpp"
    "smokestack.h"
    "steamjet.cpp"
    "steamjet.h"
    "te.cpp"
    "te.h"
    "te_armorricochet.cpp"
    "te_basebeam.cpp"
    "te_basebeam.h"
    "te_beamentpoint.cpp"
    "te_beaments.cpp"
    "te_beamlaser.cpp"
    "te_beampoints.cpp"
    "te_beamring.cpp"
    "te_beamringpoint.cpp"
    "te_beamspline.cpp"
    "te_bloodsprite.cpp"
    "te_bloodstream.cpp"
    "te_breakmodel.cpp"
    "te_bspdecal.cpp"
    "te_bubbles.cpp"
    "te_bubbletrail.cpp"
    "te_decal.cpp"
    "te_dynamiclight.cpp"
    "te_energysplash.cpp"
    "te_explosion.cpp"
    "te_fizz.cpp"
    "te_fogripple.cpp"
    "te_footprintdecal.cpp"
    "te_glassshatter.cpp"
    "te_glowsprite.cpp"
    "te_impact.cpp"
    "te_killplayerattachments.cpp"
    "te_largefunnel.cpp"
    "te_muzzleflash.cpp"
    "te_particlesystem.cpp"
    "te_particlesystem.h"
    "te_playerdecal.cpp"
    "te_showline.cpp"
    "te_smoke.cpp"
    "te_sparks.cpp"
    "te_sprite.cpp"
    "te_spritespray.cpp"
    "te_textmessage.cpp"
    "te_worlddecal.cpp"
)
source_group("Source Files\\temporary entities" FILES ${Source_Files__temporary_entities})

set(ALL_FILES
    ${Data_files}
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL1_DLL}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__temporary_entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Servers")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "server"
        TARGET_NAME_RELEASE  "server"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_hl1"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_hl1"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hl1"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_hl1"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "server"
        ARCHIVE_OUTPUT_NAME_RELEASE  "server"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl1;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl1_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl1;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/hl2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl1_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/hl2_dll"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "HL1_DLL;"
            "USES_SAVERESTORE;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "HL1_DLL;"
            "USES_SAVERESTORE;"
            "NDEBUG;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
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
    source_file_compile_options(../common/keyframe/keyframe.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoactor.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreochannel.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoevent.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoscene.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/dt_send.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/editor_sendcommand.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/keyvalues.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/server_class.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(h_export.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(init_factory.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(mapentities.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(sendproxy.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(textstatsmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\hl1\\bin\\server.dll;..\\..\\hl1\\bin\\server.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\hl1\\bin\\server.dll attrib -r ..\\..\\hl1\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\hl1\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\server.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\hl1\\bin\\server.dll attrib -r ..\\..\\hl1\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\hl1\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\hl1\\bin\\server.pdb"
        COMMENT "Copying to HL1"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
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



























set(PROJECT_NAME server_cstrike)

################################################################################
# Source groups
################################################################################
set(Data_files
#    "../../bin/base.fgd"
)
source_group("Data files" FILES ${Data_files})

set(Header_Files
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/expressionsample.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/npcevent.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/predictioncopy.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/soundenvelope.h"
    "../game_shared/takedamageinfo.h"
    "../game_shared/tf2/vehicle_mortar_shared.h"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.h"
    "../game_shared/vphysics_sound.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_textmessage.h"
    "../public/cmodel.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/coordsize.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivmodelinfo.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/igameevents.h"
    "../public/igamemovement.h"
    "../public/ihandleentity.h"
    "../public/inetworkstringtableserver.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/networkvar.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/saverestoretypes.h"
    "../public/shake.h"
    "../public/soundflags.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/usercmd.h"
    "../public/utldict.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics/vehicles.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/IKeyValuesSystem.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/worldsize.h"
    "base_transmit_proxy.h"
    "basenetworkable.h"
    "basetempentity.h"
    "damagemodifier.h"
    "eventlog.h"
    "fogcontroller.h"
    "globals.h"
    "hl2_dll/Func_Monitor.h"
    "hl2_dll/Point_Camera.h"
    "ilagcompensationmanager.h"
    "logicrelay.h"
    "mapentities.h"
    "modelentities.h"
    "netstatemgr.h"
    "physics_cannister.h"
    "physics_fx.h"
    "physics_impact_damage.h"
    "sendproxy.h"
    "skycamera.h"
    "te_effect_dispatch.h"
    "test_stressentities.h"
    "textstatsmgr.h"
    "tf2_dll/bot_base.h"
    "tf2_dll/mortar_round.h"
    "variant_t.h"
    "winlite.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../common/keyframe/keyframe.cpp"
    "../common/keyframe/keyframe.h"
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ai_activity.h"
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
    "../game_shared/bone_setup.h"
    "../game_shared/choreoactor.cpp"
    "../game_shared/choreoactor.h"
    "../game_shared/choreochannel.cpp"
    "../game_shared/choreochannel.h"
    "../game_shared/choreoevent.cpp"
    "../game_shared/choreoevent.h"
    "../game_shared/choreoscene.cpp"
    "../game_shared/choreoscene.h"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/collisionproperty.h"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamemovement.h"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/ichoreoeventcallback.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/interval.h"
    "../game_shared/iscenetokenprocessor.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/sheetsimulator.h"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/sprite.cpp"
    "../game_shared/sprite.h"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/teamplay_gamerules.cpp"
    "../game_shared/teamplay_gamerules.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.cpp"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse.h"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/collisionutils.cpp"
    "../public/collisionutils.h"
    "../public/convar.cpp"
    "../public/convar.h"
    "../public/dt_send.cpp"
    "../public/edict.h"
    "../public/editor_sendcommand.cpp"
    "../public/editor_sendcommand.h"
    "../public/eiface.h"
    "../public/event_flags.h"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/interface.h"
    "../public/ivoiceserver.h"
    "../public/keyvalues.cpp"
    "../public/mathlib.cpp"
    "../public/mathlib.h"
    "../public/measure_section.cpp"
    "../public/measure_section.h"
    "../public/mem_fgets.cpp"
    "../public/mem_fgets.h"
    "../public/mempool.cpp"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.cpp"
    "../public/plane.h"
    "../public/rope_physics.cpp"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/server_class.cpp"
    "../public/server_class.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.cpp"
    "../public/simple_physics.h"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/studio.h"
    "../public/terrainmod.h"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlbuffer.h"
    "../public/utlsymbol.cpp"
    "../public/utlsymbol.h"
    "../public/vmatrix.cpp"
    "../public/vmatrix.h"
    "actanimating.cpp"
    "actanimating.h"
    "ai_activity.cpp"
    "ai_baseactor.cpp"
    "ai_baseactor.h"
    "ai_basehumanoid.cpp"
    "ai_basehumanoid.h"
    "ai_basehumanoid_movement.cpp"
    "ai_basehumanoid_movement.h"
    "ai_basenpc.cpp"
    "ai_basenpc.h"
    "ai_basenpc_flyer.cpp"
    "ai_basenpc_flyer.h"
    "ai_basenpc_flyer_new.cpp"
    "ai_basenpc_flyer_new.h"
    "ai_basenpc_movement.cpp"
    "ai_basenpc_physicsflyer.cpp"
    "ai_basenpc_physicsflyer.h"
    "ai_basenpc_schedule.cpp"
    "ai_basenpc_squad.cpp"
    "ai_behavior.cpp"
    "ai_behavior.h"
    "ai_behavior_assault.cpp"
    "ai_behavior_assault.h"
    "ai_behavior_follow.cpp"
    "ai_behavior_follow.h"
    "ai_behavior_lead.cpp"
    "ai_behavior_lead.h"
    "ai_behavior_standoff.cpp"
    "ai_behavior_standoff.h"
    "ai_component.h"
    "ai_concommands.cpp"
    "ai_condition.cpp"
    "ai_condition.h"
    "AI_Criteria.cpp"
    "AI_Criteria.h"
    "ai_debug.h"
    "ai_default.cpp"
    "ai_default.h"
    "ai_dynamiclink.cpp"
    "ai_dynamiclink.h"
    "ai_goalentity.cpp"
    "ai_goalentity.h"
    "ai_hint.cpp"
    "ai_hint.h"
    "ai_hull.cpp"
    "ai_hull.h"
    "ai_initutils.cpp"
    "ai_initutils.h"
    "AI_Interest_Target.h"
    "ai_link.cpp"
    "ai_link.h"
    "ai_localnavigator.cpp"
    "ai_localnavigator.h"
    "ai_memory.cpp"
    "ai_memory.h"
    "ai_motor.cpp"
    "ai_motor.h"
    "ai_moveprobe.cpp"
    "ai_moveprobe.h"
    "ai_moveshoot.cpp"
    "ai_moveshoot.h"
    "ai_movesolver.cpp"
    "ai_movesolver.h"
    "ai_movetypes.h"
    "ai_namespaces.cpp"
    "ai_namespaces.h"
    "ai_nav_property.cpp"
    "ai_nav_property.h"
    "ai_navgoaltype.h"
    "ai_navigator.cpp"
    "ai_navigator.h"
    "ai_navtype.h"
    "ai_network.cpp"
    "ai_network.h"
    "ai_networkmanager.cpp"
    "ai_networkmanager.h"
    "ai_node.cpp"
    "ai_node.h"
    "ai_npcstate.h"
    "ai_pathfinder.cpp"
    "ai_pathfinder.h"
    "ai_planesolver.cpp"
    "ai_planesolver.h"
    "AI_ResponseSystem.cpp"
    "AI_ResponseSystem.h"
    "ai_route.cpp"
    "ai_route.h"
    "ai_routedist.h"
    "ai_saverestore.cpp"
    "ai_saverestore.h"
    "ai_schedule.cpp"
    "ai_schedule.h"
    "ai_scriptconditions.cpp"
    "ai_scriptconditions.h"
    "ai_senses.cpp"
    "ai_senses.h"
    "ai_speech.cpp"
    "ai_speech.h"
    "ai_squad.cpp"
    "ai_squad.h"
    "ai_squadslot.cpp"
    "ai_squadslot.h"
    "ai_tacticalservices.cpp"
    "ai_tacticalservices.h"
    "ai_task.cpp"
    "ai_task.h"
    "ai_trackpather.cpp"
    "ai_trackpather.h"
    "ai_utils.cpp"
    "ai_utils.h"
    "ai_waypoint.cpp"
    "ai_waypoint.h"
    "animating.cpp"
    "base_transmit_proxy.cpp"
    "baseanimating.h"
    "BaseAnimatingOverlay.cpp"
    "BaseAnimatingOverlay.h"
    "basecombatcharacter.cpp"
    "basecombatcharacter.h"
    "basecombatweapon.cpp"
    "basecombatweapon.h"
    "baseentity.cpp"
    "baseentity.h"
    "baseflex.cpp"
    "baseflex.h"
    "basenetworkable.cpp"
    "basetoggle.h"
    "baseviewmodel.cpp"
    "baseviewmodel.h"
    "bitstring.cpp"
    "bitstring.h"
    "bmodels.cpp"
    "buttons.cpp"
    "buttons.h"
    "cbase.cpp"
    "cbase.h"
    "client.cpp"
    "client.h"
    "controlentities.cpp"
    "CRagdollMagnet.cpp"
    "cterrainmorph.cpp"
    "damagemodifier.cpp"
    "doors.cpp"
    "doors.h"
    "dynamiclight.cpp"
    "effects.cpp"
    "EffectsServer.cpp"
    "enginecallback.h"
    "entityapi.h"
    "EntityFlame.cpp"
    "entityinput.h"
    "entitylist.cpp"
    "entitylist.h"
    "entitymapdata.h"
    "entityoutput.h"
    "env_entity_maker.cpp"
    "env_screenoverlay.cpp"
    "env_texturetoggle.cpp"
    "env_zoom.cpp"
    "EnvBeam.cpp"
    "EnvFade.cpp"
    "EnvLaser.cpp"
    "EnvLaser.h"
    "EnvMessage.cpp"
    "EnvMessage.h"
    "envmicrophone.cpp"
    "EnvShake.cpp"
    "EnvSpark.cpp"
    "event_tempentity_tester.h"
    "eventlog.cpp"
    "eventqueue.h"
    "explode.cpp"
    "explode.h"
    "filters.cpp"
    "filters.h"
    "fire.cpp"
    "fire.h"
    "fire_smoke.cpp"
    "fire_smoke.h"
    "fogcontroller.cpp"
    "fourwheelvehiclephysics.cpp"
    "fourwheelvehiclephysics.h"
    "func_areaportal.cpp"
    "func_areaportalbase.cpp"
    "func_areaportalbase.h"
    "func_areaportalwindow.cpp"
    "func_areaportalwindow.h"
    "func_break.cpp"
    "func_break.h"
    "func_breakablesurf.cpp"
    "func_breakablesurf.h"
    "func_dust.cpp"
    "func_lod.cpp"
    "func_movelinear.cpp"
    "func_movelinear.h"
    "func_occluder.cpp"
    "func_smokevolume.cpp"
    "game.cpp"
    "game.h"
    "game_ui.cpp"
    "gameinterface.cpp"
    "gameinterface.h"
    "gametrace_dll.cpp"
    "genericactor.cpp"
    "genericmonster.cpp"
    "gib.cpp"
    "gib.h"
    "globals.cpp"
    "globalstate.cpp"
    "globalstate.h"
    "globalstate_private.h"
    "guntarget.cpp"
    "h_ai.cpp"
    "h_export.cpp"
    "hierarchy.cpp"
    "hierarchy.h"
    "init_factory.cpp"
    "init_factory.h"
    "intermission.cpp"
    "iservervehicle.h"
    "item_world.cpp"
    "items.h"
    "lightglow.cpp"
    "lights.cpp"
    "lights.h"
    "locksounds.h"
    "logic_navigation.cpp"
    "logicauto.cpp"
    "logicentities.cpp"
    "logicrelay.cpp"
    "mapentities.cpp"
    "maprules.cpp"
    "maprules.h"
    "message_entity.cpp"
    "modelentities.cpp"
    "movehelper_server.cpp"
    "movehelper_server.h"
    "movement.cpp"
    "movie_explosion.h"
    "ndebugoverlay.cpp"
    "ndebugoverlay.h"
    "netstatemgr.cpp"
    "networkstringtable_gamedll.h"
    "particle_fire.h"
    "particle_light.cpp"
    "particle_light.h"
    "particle_smokegrenade.h"
    "pathcorner.cpp"
    "phys_controller.cpp"
    "phys_controller.h"
    "physconstraint.cpp"
    "physics.cpp"
    "physics.h"
    "physics_bone_follower.cpp"
    "physics_cannister.cpp"
    "physics_fx.cpp"
    "physics_impact_damage.cpp"
    "physics_main.cpp"
    "physics_prop_ragdoll.cpp"
    "physics_prop_ragdoll.h"
    "physobj.cpp"
    "physobj.h"
    "plats.cpp"
    "player.cpp"
    "player.h"
    "player_command.cpp"
    "player_command.h"
    "player_lagcompensation.cpp"
    "player_resource.cpp"
    "player_resource.h"
    "playerlocaldata.cpp"
    "playerlocaldata.h"
    "point_playermoveconstraint.cpp"
    "point_template.cpp"
    "point_template.h"
    "pointanglesensor.cpp"
    "PointAngularVelocitySensor.cpp"
    "pointhurt.cpp"
    "pointteleport.cpp"
    "props.cpp"
    "props.h"
    "recipientfilter.cpp"
    "recipientfilter.h"
    "rope.cpp"
    "rope.h"
    "saverestore_gamedll.cpp"
    "sceneentity.cpp"
    "sceneentity.h"
    "scripted.cpp"
    "scripted.h"
    "scriptedtarget.cpp"
    "scriptedtarget.h"
    "sendproxy.cpp"
    "shadowcontrol.cpp"
    "simtimer.cpp"
    "simtimer.h"
    "skycamera.cpp"
    "sound.cpp"
    "soundent.cpp"
    "soundent.h"
    "soundscape.h"
    "splash.cpp"
    "splash.h"
    "subs.cpp"
    "sun.cpp"
    "tanktrain.cpp"
    "te_effect_dispatch.cpp"
    "team.cpp"
    "team.h"
    "team_spawnpoint.cpp"
    "team_spawnpoint.h"
    "TemplateEntities.cpp"
    "TemplateEntities.h"
    "tempmonster.cpp"
    "terrainmodmgr.cpp"
    "terrainmodmgr.h"
    "test_proxytoggle.cpp"
    "test_stressentities.cpp"
    "testfunctions.cpp"
    "testtraceline.cpp"
    "textstatsmgr.cpp"
    "trains.h"
    "triggers.cpp"
    "triggers.h"
    "util.cpp"
    "util.h"
    "variant_t.cpp"
    "vguiscreen.cpp"
    "vguiscreen.h"
    "wcedit.cpp"
    "wcedit.h"
    "world.cpp"
    "world.h"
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
    "../game_shared/cstrike/cs_shareddefs.h"
    "../game_shared/cstrike/cs_usermessages.cpp"
    "../game_shared/cstrike/cs_weapon_parse.cpp"
    "../game_shared/cstrike/cs_weapon_parse.h"
    "../game_shared/cstrike/flashbang_projectile.cpp"
    "../game_shared/cstrike/flashbang_projectile.h"
    "../game_shared/cstrike/hegrenade_projectile.cpp"
    "../game_shared/cstrike/hegrenade_projectile.h"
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
    "cstrike/cs_bot_temp.cpp"
    "cstrike/cs_client.cpp"
    "cstrike/cs_client.h"
    "cstrike/cs_eventlog.cpp"
    "cstrike/cs_hostage.cpp"
    "cstrike/cs_hostage.h"
    "cstrike/cs_player.cpp"
    "cstrike/cs_player.h"
    "cstrike/cs_playermove.cpp"
    "cstrike/cs_team.cpp"
    "cstrike/cs_team.h"
    "cstrike/func_bomb_target.cpp"
    "cstrike/func_buy_zone.cpp"
    "cstrike/item_assaultsuit.cpp"
    "cstrike/item_kevlar.cpp"
    "cstrike/mapinfo.cpp"
    "cstrike/mapinfo.h"
)
source_group("Source Files\\CounterStrike DLL" FILES ${Source_Files__CounterStrike_DLL})

set(Source_Files__HL2_DLL
    "hl2_dll/env_speaker.cpp"
    "npc_talker.cpp"
    "npc_talker.h"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/physics_shared.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/SpriteTrail.h"
    "../game_shared/tf2/tf_playeranimstate.h"
    "BasePropDoor.h"
    "cplane.h"
    "envmicrophone.h"
    #"hl1_dll/hl1_weapon_handgrenade.h"
    "hl2_dll/grenade_hopwire.h"
    "hl2_dll/npc_vehicledriver.h"
    "hl2_dll/vehicle_crane.h"
    "hl2_dll/weapon_physcannon.h"
    "tf2_dll/tf_obj_mcv_selection_panel.h"
    "tf2_dll/tf_walker_base.h"
    "tf2_dll/tf_walker_ministrider.h"
    "tf2_dll/tf_walker_strider.h"
    "vehicle_sounds.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__temporary_entities
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/usermessages.cpp"
    "basetempentity.cpp"
    "cplane.cpp"
    "event_tempentity_tester.cpp"
    "hl2_dll/antlion_dust.h"
    "hl2_dll/assassin_smoke.h"
    "movie_explosion.cpp"
    "particle_fire.cpp"
    "particle_smokegrenade.cpp"
    "plasma.cpp"
    "plasma.h"
    "smoke_trail.h"
    "smokestack.cpp"
    "smokestack.h"
    "steamjet.cpp"
    "steamjet.h"
    "te.cpp"
    "te.h"
    "te_armorricochet.cpp"
    "te_basebeam.cpp"
    "te_basebeam.h"
    "te_beamentpoint.cpp"
    "te_beaments.cpp"
    "te_beamlaser.cpp"
    "te_beampoints.cpp"
    "te_beamring.cpp"
    "te_beamringpoint.cpp"
    "te_beamspline.cpp"
    "te_bloodsprite.cpp"
    "te_bloodstream.cpp"
    "te_breakmodel.cpp"
    "te_bspdecal.cpp"
    "te_bubbles.cpp"
    "te_bubbletrail.cpp"
    "te_decal.cpp"
    "te_dynamiclight.cpp"
    "te_energysplash.cpp"
    "te_explosion.cpp"
    "te_fizz.cpp"
    "te_fogripple.cpp"
    "te_footprintdecal.cpp"
    "te_glassshatter.cpp"
    "te_glowsprite.cpp"
    "te_impact.cpp"
    "te_killplayerattachments.cpp"
    "te_largefunnel.cpp"
    "te_muzzleflash.cpp"
    "te_particlesystem.cpp"
    "te_particlesystem.h"
    "te_playerdecal.cpp"
    "te_showline.cpp"
    "te_smoke.cpp"
    "te_sparks.cpp"
    "te_sprite.cpp"
    "te_spritespray.cpp"
    "te_textmessage.cpp"
    "te_worlddecal.cpp"
)
source_group("Source Files\\temporary entities" FILES ${Source_Files__temporary_entities})

set(ALL_FILES
    ${Data_files}
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__CounterStrike_DLL}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__temporary_entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Servers")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "server"
        TARGET_NAME_RELEASE  "server"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_CounterStrike"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hl1"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_CounterStrike"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "server"
        ARCHIVE_OUTPUT_NAME_RELEASE  "server"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/cstrike;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/cstrike;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/cstrike"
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
            "USES_SAVERESTORE;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "NDEBUG;"
            "CSTRIKE_DLL;"
            "USES_SAVERESTORE;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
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
    source_file_compile_options(../common/keyframe/keyframe.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoactor.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreochannel.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoevent.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoscene.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/dt_send.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/editor_sendcommand.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/keyvalues.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/server_class.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(h_export.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(init_factory.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(mapentities.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(sendproxy.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(textstatsmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\cstrike\\bin\\server.dll;..\\..\\cstrike\\bin\\server.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\cstrike\\bin\\server.dll attrib -r ..\\..\\cstrike\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\cstrike\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\server.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\cstrike\\bin\\server.dll attrib -r ..\\..\\cstrike\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\cstrike\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\cstrike\\bin\\server.pdb"
        COMMENT "Copying to HL1"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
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



























set(PROJECT_NAME server_tf2)

################################################################################
# Source groups
################################################################################
set(Data_files
#    "../../bin/base.fgd"
#    "../../bin/tf2.fgd"
)
source_group("Data files" FILES ${Data_files})

set(Header_Files
    "../game_shared/ammodef.h"
    "../game_shared/beam_flags.h"
    "../game_shared/decals.h"
    "../game_shared/effect_dispatch_data.h"
    "../game_shared/ehandle.h"
    "../game_shared/entitylist_base.h"
    "../game_shared/expressionsample.h"
    "../game_shared/IEffects.h"
    "../game_shared/imovehelper.h"
    "../game_shared/in_buttons.h"
    "../game_shared/ipredictionsystem.h"
    "../game_shared/itempents.h"
    "../game_shared/IVehicle.h"
    "../game_shared/movevars_shared.h"
    "../game_shared/npcevent.h"
    "../game_shared/playernet_vars.h"
    "../game_shared/predictable_entity.h"
    "../game_shared/predictioncopy.h"
    "../game_shared/rope_helpers.h"
    "../game_shared/serial_entity.h"
    "../game_shared/shared_classnames.h"
    "../game_shared/shareddefs.h"
    "../game_shared/sharedInterface.h"
    "../game_shared/soundenvelope.h"
    "../game_shared/takedamageinfo.h"
    "../game_shared/tf2/vehicle_mortar_shared.h"
    "../game_shared/usermessages.h"
    "../game_shared/util_shared.h"
    "../game_shared/vphysics_sound.h"
    "../public/amd3dx.h"
    "../public/appframework/IAppSystem.h"
    "../public/basehandle.h"
    "../public/basetypes.h"
    "../public/bitbuf.h"
    "../public/bitvec.h"
    "../public/bspfile.h"
    "../public/bspflags.h"
    "../public/bumpvects.h"
    "../public/characterset.h"
    "../public/client_class.h"
    "../public/client_textmessage.h"
    "../public/cmodel.h"
    "../public/Color.h"
    "../public/commonmacros.h"
    "../public/const.h"
    "../public/coordsize.h"
    "../public/customentity.h"
    "../public/datamap.h"
    "../public/dlight.h"
    "../public/dt_common.h"
    "../public/dt_recv.h"
    "../public/dt_send.h"
    "../public/engine/icollideable.h"
    "../public/engine/IEngineSound.h"
    "../public/engine/IEngineTrace.h"
    "../public/engine/IStaticPropMgr.h"
    "../public/engine/ivmodelinfo.h"
    "../public/filesystem.h"
    "../public/filesystem_helpers.h"
    "../public/fmtstr.h"
    "../public/gametrace.h"
    "../public/globalvars_base.h"
    "../public/icliententity.h"
    "../public/iclientnetworkable.h"
    "../public/iclientrenderable.h"
    "../public/iclientunknown.h"
    "../public/icvar.h"
    "../public/igameevents.h"
    "../public/igamemovement.h"
    "../public/ihandleentity.h"
    "../public/inetworkstringtableserver.h"
    "../public/irecipientfilter.h"
    "../public/isaverestore.h"
    "../public/iserverentity.h"
    "../public/iservernetworkable.h"
    "../public/ispatialpartition.h"
    "../public/keyvalues.h"
    "../public/materialsystem/imaterial.h"
    "../public/materialsystem/imaterialvar.h"
    "../public/networkvar.h"
    "../public/PlayerState.h"
    "../public/processor_detect.h"
    "../public/protected_things.h"
    "../public/saverestoretypes.h"
    "../public/shake.h"
    "../public/soundflags.h"
    "../public/string_t.h"
    "../public/stringpool.h"
    "../public/tier0/dbg.h"
    "../public/tier0/fasttimer.h"
    "../public/tier0/mem.h"
    "../public/tier0/memalloc.h"
    "../public/tier0/memdbgoff.h"
    "../public/tier0/memdbgon.h"
    "../public/tier0/platform.h"
    "../public/tier0/vprof.h"
    "../public/usercmd.h"
    "../public/utldict.h"
    "../public/utllinkedlist.h"
    "../public/utlmap.h"
    "../public/utlmemory.h"
    "../public/utlpriorityqueue.h"
    "../public/utlrbtree.h"
    "../public/utlvector.h"
    "../public/vallocator.h"
    "../public/vcollide.h"
    "../public/vcollide_parse.h"
    "../public/vector.h"
    "../public/vector2d.h"
    "../public/vector4d.h"
    "../public/vphysics/constraints.h"
    "../public/vphysics/vehicles.h"
    "../public/vphysics_interface.h"
    "../public/vplane.h"
    "../public/vstdlib/IKeyValuesSystem.h"
    "../public/vstdlib/random.h"
    "../public/vstdlib/strtools.h"
    "../public/vstdlib/vstdlib.h"
    "../public/worldsize.h"
    "base_transmit_proxy.h"
    "basenetworkable.h"
    "basetempentity.h"
    "damagemodifier.h"
    "eventlog.h"
    "fogcontroller.h"
    "globals.h"
    "hl2_dll/Func_Monitor.h"
    "hl2_dll/Point_Camera.h"
    "ilagcompensationmanager.h"
    "logicrelay.h"
    "mapentities.h"
    "modelentities.h"
    "netstatemgr.h"
    "physics_cannister.h"
    "physics_fx.h"
    "physics_impact_damage.h"
    "sendproxy.h"
    "skycamera.h"
    "te_effect_dispatch.h"
    "test_stressentities.h"
    "textstatsmgr.h"
    "tf2_dll/bot_base.h"
    "tf2_dll/mortar_round.h"
    "variant_t.h"
    "winlite.h"
)
source_group("Header Files" FILES ${Header_Files})

set(Source_Files
    "../common/keyframe/keyframe.cpp"
    "../common/keyframe/keyframe.h"
    "../game_shared/activitylist.cpp"
    "../game_shared/activitylist.h"
    "../game_shared/ai_activity.h"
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
    "../game_shared/bone_setup.h"
    "../game_shared/choreoactor.cpp"
    "../game_shared/choreoactor.h"
    "../game_shared/choreochannel.cpp"
    "../game_shared/choreochannel.h"
    "../game_shared/choreoevent.cpp"
    "../game_shared/choreoevent.h"
    "../game_shared/choreoscene.cpp"
    "../game_shared/choreoscene.h"
    "../game_shared/collisionproperty.cpp"
    "../game_shared/collisionproperty.h"
    "../game_shared/decals.cpp"
    "../game_shared/effect_dispatch_data.cpp"
    "../game_shared/ehandle.cpp"
    "../game_shared/entitylist_base.cpp"
    "../game_shared/env_wind_shared.cpp"
    "../game_shared/env_wind_shared.h"
    "../game_shared/func_dust_shared.h"
    "../game_shared/gamemovement.cpp"
    "../game_shared/gamemovement.h"
    "../game_shared/gamerules.cpp"
    "../game_shared/gamerules.h"
    "../game_shared/gamestringpool.cpp"
    "../game_shared/gamestringpool.h"
    "../game_shared/gamevars_shared.cpp"
    "../game_shared/gamevars_shared.h"
    "../game_shared/ichoreoeventcallback.h"
    "../game_shared/igamesystem.cpp"
    "../game_shared/igamesystem.h"
    "../game_shared/interval.cpp"
    "../game_shared/interval.h"
    "../game_shared/iscenetokenprocessor.h"
    "../game_shared/movevars_shared.cpp"
    "../game_shared/multiplay_gamerules.cpp"
    "../game_shared/multiplay_gamerules.h"
    "../game_shared/physics_main_shared.cpp"
    "../game_shared/physics_saverestore.cpp"
    "../game_shared/physics_saverestore.h"
    "../game_shared/physics_shared.cpp"
    "../game_shared/precache_register.cpp"
    "../game_shared/precache_register.h"
    "../game_shared/predictableid.cpp"
    "../game_shared/predictableid.h"
    "../game_shared/ragdoll_shared.cpp"
    "../game_shared/rope_helpers.cpp"
    "../game_shared/saverestore.cpp"
    "../game_shared/saverestore.h"
    "../game_shared/saverestore_bitstring.h"
    "../game_shared/saverestore_utlvector.h"
    "../game_shared/scriptevent.h"
    "../game_shared/sheetsimulator.cpp"
    "../game_shared/sheetsimulator.h"
    "../game_shared/singleplay_gamerules.cpp"
    "../game_shared/singleplay_gamerules.h"
    "../game_shared/SoundEmitterSystem.cpp"
    "../game_shared/SoundEmitterSystemBase.cpp"
    "../game_shared/SoundEmitterSystemBase.h"
    "../game_shared/soundenvelope.cpp"
    "../game_shared/sprite.cpp"
    "../game_shared/sprite.h"
    "../game_shared/takedamageinfo.cpp"
    "../game_shared/teamplay_gamerules.cpp"
    "../game_shared/teamplay_gamerules.h"
    "../game_shared/tempentity.h"
    "../game_shared/terrainmodmgr_shared.h"
    "../game_shared/test_ehandle.cpp"
    "../game_shared/util_shared.cpp"
    "../game_shared/voice_common.h"
    "../game_shared/voice_gamemgr.cpp"
    "../game_shared/voice_gamemgr.h"
    "../game_shared/weapon_parse.cpp"
    "../game_shared/weapon_parse.h"
    "../game_shared/weapon_parse_default.cpp"
    "../public/bitbuf.cpp"
    "../public/characterset.cpp"
    "../public/checksum_crc.cpp"
    "../public/checksum_crc.h"
    "../public/collisionutils.cpp"
    "../public/collisionutils.h"
    "../public/convar.cpp"
    "../public/convar.h"
    "../public/dt_send.cpp"
    "../public/edict.h"
    "../public/editor_sendcommand.cpp"
    "../public/editor_sendcommand.h"
    "../public/eiface.h"
    "../public/event_flags.h"
    "../public/filesystem_helpers.cpp"
    "../public/interface.cpp"
    "../public/interface.h"
    "../public/ivoiceserver.h"
    "../public/keyvalues.cpp"
    "../public/mathlib.cpp"
    "../public/mathlib.h"
    "../public/measure_section.cpp"
    "../public/measure_section.h"
    "../public/mem_fgets.cpp"
    "../public/mem_fgets.h"
    "../public/mempool.cpp"
    "../public/mempool.h"
    "../public/model_types.h"
    "../public/networkstringtabledefs.h"
    "../public/networkvar.cpp"
    "../public/plane.h"
    "../public/rope_physics.cpp"
    "../public/rope_physics.h"
    "../public/rope_shared.h"
    "../public/server_class.cpp"
    "../public/server_class.h"
    "../public/shattersurfacetypes.h"
    "../public/simple_physics.cpp"
    "../public/simple_physics.h"
    "../public/stringpool.cpp"
    "../public/stringregistry.cpp"
    "../public/stringregistry.h"
    "../public/studio.h"
    "../public/terrainmod.h"
    "../public/tier0/memoverride.cpp"
    "../public/UserCmd.cpp"
    "../public/utlbuffer.cpp"
    "../public/utlbuffer.h"
    "../public/utlsymbol.cpp"
    "../public/utlsymbol.h"
    "../public/vmatrix.cpp"
    "../public/vmatrix.h"
    "actanimating.cpp"
    "actanimating.h"
    "ai_activity.cpp"
    "ai_baseactor.cpp"
    "ai_baseactor.h"
    "ai_basehumanoid.cpp"
    "ai_basehumanoid.h"
    "ai_basehumanoid_movement.cpp"
    "ai_basehumanoid_movement.h"
    "ai_basenpc.cpp"
    "ai_basenpc.h"
    "ai_basenpc_flyer.cpp"
    "ai_basenpc_flyer.h"
    "ai_basenpc_flyer_new.cpp"
    "ai_basenpc_flyer_new.h"
    "ai_basenpc_movement.cpp"
    "ai_basenpc_physicsflyer.cpp"
    "ai_basenpc_physicsflyer.h"
    "ai_basenpc_schedule.cpp"
    "ai_basenpc_squad.cpp"
    "ai_behavior.cpp"
    "ai_behavior.h"
    "ai_behavior_assault.cpp"
    "ai_behavior_assault.h"
    "ai_behavior_follow.cpp"
    "ai_behavior_follow.h"
    "ai_behavior_lead.cpp"
    "ai_behavior_lead.h"
    "ai_behavior_standoff.cpp"
    "ai_behavior_standoff.h"
    "ai_component.h"
    "ai_concommands.cpp"
    "ai_condition.cpp"
    "ai_condition.h"
    "AI_Criteria.cpp"
    "AI_Criteria.h"
    "ai_debug.h"
    "ai_default.cpp"
    "ai_default.h"
    "ai_dynamiclink.cpp"
    "ai_dynamiclink.h"
    "ai_goalentity.cpp"
    "ai_goalentity.h"
    "ai_hint.cpp"
    "ai_hint.h"
    "ai_hull.cpp"
    "ai_hull.h"
    "ai_initutils.cpp"
    "ai_initutils.h"
    "AI_Interest_Target.h"
    "ai_link.cpp"
    "ai_link.h"
    "ai_localnavigator.cpp"
    "ai_localnavigator.h"
    "ai_memory.cpp"
    "ai_memory.h"
    "ai_motor.cpp"
    "ai_motor.h"
    "ai_moveprobe.cpp"
    "ai_moveprobe.h"
    "ai_moveshoot.cpp"
    "ai_moveshoot.h"
    "ai_movesolver.cpp"
    "ai_movesolver.h"
    "ai_movetypes.h"
    "ai_namespaces.cpp"
    "ai_namespaces.h"
    "ai_nav_property.cpp"
    "ai_nav_property.h"
    "ai_navgoaltype.h"
    "ai_navigator.cpp"
    "ai_navigator.h"
    "ai_navtype.h"
    "ai_network.cpp"
    "ai_network.h"
    "ai_networkmanager.cpp"
    "ai_networkmanager.h"
    "ai_node.cpp"
    "ai_node.h"
    "ai_npcstate.h"
    "ai_pathfinder.cpp"
    "ai_pathfinder.h"
    "ai_planesolver.cpp"
    "ai_planesolver.h"
    "AI_ResponseSystem.cpp"
    "AI_ResponseSystem.h"
    "ai_route.cpp"
    "ai_route.h"
    "ai_routedist.h"
    "ai_saverestore.cpp"
    "ai_saverestore.h"
    "ai_schedule.cpp"
    "ai_schedule.h"
    "ai_scriptconditions.cpp"
    "ai_scriptconditions.h"
    "ai_senses.cpp"
    "ai_senses.h"
    "ai_speech.cpp"
    "ai_speech.h"
    "ai_squad.cpp"
    "ai_squadslot.cpp"
    "ai_squadslot.h"
    "ai_tacticalservices.cpp"
    "ai_tacticalservices.h"
    "ai_task.cpp"
    "ai_task.h"
    "ai_trackpather.cpp"
    "ai_trackpather.h"
    "ai_utils.cpp"
    "ai_utils.h"
    "ai_waypoint.cpp"
    "ai_waypoint.h"
    "animating.cpp"
    "base_transmit_proxy.cpp"
    "baseanimating.h"
    "BaseAnimatingOverlay.cpp"
    "BaseAnimatingOverlay.h"
    "basecombatcharacter.cpp"
    "basecombatcharacter.h"
    "basecombatweapon.cpp"
    "basecombatweapon.h"
    "baseentity.cpp"
    "baseentity.h"
    "baseflex.cpp"
    "baseflex.h"
    "basegrenade_concussion.cpp"
    "basegrenade_contact.cpp"
    "basegrenade_timed.cpp"
    "basenetworkable.cpp"
    "basetoggle.h"
    "baseviewmodel.cpp"
    "baseviewmodel.h"
    "bitstring.cpp"
    "bitstring.h"
    "bmodels.cpp"
    "buttons.cpp"
    "buttons.h"
    "cbase.cpp"
    "cbase.h"
    "client.cpp"
    "client.h"
    "controlentities.cpp"
    "CRagdollMagnet.cpp"
    "damagemodifier.cpp"
    "doors.cpp"
    "doors.h"
    "dynamiclight.cpp"
    "effects.cpp"
    "EffectsServer.cpp"
    "enginecallback.h"
    "entityapi.h"
    "EntityFlame.cpp"
    "entityinput.h"
    "entitylist.cpp"
    "entitylist.h"
    "entitymapdata.h"
    "entityoutput.h"
    "env_entity_maker.cpp"
    "env_screenoverlay.cpp"
    "env_texturetoggle.cpp"
    "env_zoom.cpp"
    "EnvBeam.cpp"
    "EnvFade.cpp"
    "EnvLaser.cpp"
    "EnvLaser.h"
    "EnvMessage.cpp"
    "EnvMessage.h"
    "envmicrophone.cpp"
    "EnvShake.cpp"
    "EnvSpark.cpp"
    "event_tempentity_tester.h"
    "eventlog.cpp"
    "eventqueue.h"
    "explode.cpp"
    "explode.h"
    "filters.cpp"
    "filters.h"
    "fire.cpp"
    "fire.h"
    "fire_smoke.cpp"
    "fire_smoke.h"
    "fogcontroller.cpp"
    "fourwheelvehiclephysics.cpp"
    "fourwheelvehiclephysics.h"
    "func_areaportal.cpp"
    "func_areaportalbase.cpp"
    "func_areaportalbase.h"
    "func_areaportalwindow.cpp"
    "func_areaportalwindow.h"
    "func_break.cpp"
    "func_break.h"
    "func_breakablesurf.cpp"
    "func_breakablesurf.h"
    "func_dust.cpp"
    "func_lod.cpp"
    "func_movelinear.cpp"
    "func_movelinear.h"
    "func_occluder.cpp"
    "func_smokevolume.cpp"
    "game.cpp"
    "game.h"
    "game_ui.cpp"
    "gameinterface.cpp"
    "gameinterface.h"
    "gametrace_dll.cpp"
    "genericactor.cpp"
    "genericmonster.cpp"
    "gib.cpp"
    "gib.h"
    "globals.cpp"
    "globalstate.cpp"
    "globalstate.h"
    "globalstate_private.h"
    "grenadethrown.cpp"
    "grenadethrown.h"
    "guntarget.cpp"
    "h_ai.cpp"
    "h_cycler.cpp"
    "h_export.cpp"
    "hierarchy.cpp"
    "hierarchy.h"
    "init_factory.cpp"
    "init_factory.h"
    "intermission.cpp"
    "iservervehicle.h"
    "item_world.cpp"
    "items.h"
    "lightglow.cpp"
    "lights.cpp"
    "lights.h"
    "locksounds.h"
    "logic_navigation.cpp"
    "logicauto.cpp"
    "logicentities.cpp"
    "logicrelay.cpp"
    "mapentities.cpp"
    "maprules.cpp"
    "maprules.h"
    "message_entity.cpp"
    "modelentities.cpp"
    "monstermaker.cpp"
    "monstermaker.h"
    "movehelper_server.cpp"
    "movehelper_server.h"
    "movement.cpp"
    "movie_explosion.h"
    "ndebugoverlay.cpp"
    "ndebugoverlay.h"
    "netstatemgr.cpp"
    "networkstringtable_gamedll.h"
    "particle_fire.h"
    "particle_light.cpp"
    "particle_light.h"
    "particle_smokegrenade.h"
    "pathcorner.cpp"
    "phys_controller.cpp"
    "phys_controller.h"
    "physconstraint.cpp"
    "physics.cpp"
    "physics.h"
    "physics_bone_follower.cpp"
    "physics_bone_follower.h"
    "physics_cannister.cpp"
    "physics_fx.cpp"
    "physics_impact_damage.cpp"
    "physics_main.cpp"
    "physics_prop_ragdoll.cpp"
    "physics_prop_ragdoll.h"
    "physobj.cpp"
    "physobj.h"
    "plats.cpp"
    "player.cpp"
    "player.h"
    "player_command.cpp"
    "player_command.h"
    "player_lagcompensation.cpp"
    "player_resource.cpp"
    "player_resource.h"
    "playerlocaldata.cpp"
    "playerlocaldata.h"
    "point_playermoveconstraint.cpp"
    "point_template.cpp"
    "point_template.h"
    "pointanglesensor.cpp"
    "PointAngularVelocitySensor.cpp"
    "pointhurt.cpp"
    "pointteleport.cpp"
    "props.cpp"
    "props.h"
    "recipientfilter.cpp"
    "recipientfilter.h"
    "rope.cpp"
    "rope.h"
    "saverestore_gamedll.cpp"
    "sceneentity.cpp"
    "sceneentity.h"
    "scripted.cpp"
    "scripted.h"
    "scriptedtarget.cpp"
    "scriptedtarget.h"
    "sendproxy.cpp"
    "shadowcontrol.cpp"
    "simtimer.cpp"
    "simtimer.h"
    "skycamera.cpp"
    "sound.cpp"
    "soundent.cpp"
    "soundent.h"
    "soundscape.h"
    "splash.cpp"
    "splash.h"
    "subs.cpp"
    "sun.cpp"
    "tanktrain.cpp"
    "te_effect_dispatch.cpp"
    "team.cpp"
    "team.h"
    "team_spawnpoint.cpp"
    "team_spawnpoint.h"
    "TemplateEntities.cpp"
    "TemplateEntities.h"
    "tempmonster.cpp"
    "terrainmodmgr.cpp"
    "terrainmodmgr.h"
    "test_proxytoggle.cpp"
    "test_stressentities.cpp"
    "testfunctions.cpp"
    "testtraceline.cpp"
    "textstatsmgr.cpp"
    "trains.h"
    "triggers.cpp"
    "triggers.h"
    "util.cpp"
    "util.h"
    "variant_t.cpp"
    "vguiscreen.cpp"
    "vguiscreen.h"
    "wcedit.cpp"
    "wcedit.h"
    "world.cpp"
    "world.h"
)
source_group("Source Files" FILES ${Source_Files})

set(Source_Files__HL2_DLL
    "basebludgeonweapon.h"
    "hl2_dll/ai_allymanager.cpp"
    "hl2_dll/env_speaker.cpp"
    "hl2_dll/weapon_flaregun.h"
    "hl2_dll/weapon_gauss.h"
    "hl2_dll/weapon_rpg.h"
    "npc_talker.cpp"
    "npc_talker.h"
)
source_group("Source Files\\HL2 DLL" FILES ${Source_Files__HL2_DLL})

set(Source_Files__Precompiled_Header
    "stdafx.cpp"
)
source_group("Source Files\\Precompiled Header" FILES ${Source_Files__Precompiled_Header})

set(Source_Files__TF2_DLL
    "../game_shared/basetfplayer_shared.h"
    "../game_shared/env_meteor_shared.cpp"
    "../game_shared/env_meteor_shared.h"
    "../game_shared/hl2/basehlcombatweapon_shared.h"
    "../game_shared/hl2_player_shared.h"
    "../game_shared/mapdata_shared.h"
    "../game_shared/physics_shared.h"
    "../game_shared/ragdoll_shared.h"
    "../game_shared/saverestore_utlsymbol.h"
    "../game_shared/solidsetdefaults.h"
    "../game_shared/SpriteTrail.h"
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
    "../game_shared/tf2/grenade_antipersonnel.cpp"
    "../game_shared/tf2/grenade_antipersonnel.h"
    "../game_shared/tf2/grenade_base_empable.cpp"
    "../game_shared/tf2/grenade_base_empable.h"
    "../game_shared/tf2/grenade_emp.cpp"
    "../game_shared/tf2/grenade_emp.h"
    "../game_shared/tf2/grenade_limpetmine.cpp"
    "../game_shared/tf2/grenade_limpetmine.h"
    "../game_shared/tf2/grenade_objectsapper.cpp"
    "../game_shared/tf2/grenade_objectsapper.h"
    "../game_shared/tf2/grenade_rocket.cpp"
    "../game_shared/tf2/grenade_rocket.h"
    "../game_shared/tf2/grenade_stickybomb.cpp"
    "../game_shared/tf2/ihasbuildpoints.h"
    "../game_shared/tf2/plasmaprojectile.cpp"
    "../game_shared/tf2/plasmaprojectile.h"
    "../game_shared/tf2/plasmaprojectile_shared.cpp"
    "../game_shared/tf2/plasmaprojectile_shared.h"
    "../game_shared/tf2/techtree.cpp"
    "../game_shared/tf2/techtree.h"
    "../game_shared/tf2/techtree_parse.cpp"
    "../game_shared/tf2/tf_gamerules.cpp"
    "../game_shared/tf2/tf_gamerules.h"
    "../game_shared/tf2/tf_obj_base_manned_gun.cpp"
    "../game_shared/tf2/tf_obj_base_manned_gun.h"
    "../game_shared/tf2/tf_obj_basedrivergun_shared.cpp"
    "../game_shared/tf2/tf_obj_basedrivergun_shared.h"
    "../game_shared/tf2/tf_obj_baseupgrade_shared.cpp"
    "../game_shared/tf2/tf_obj_baseupgrade_shared.h"
    "../game_shared/tf2/tf_obj_driver_machinegun_shared.cpp"
    "../game_shared/tf2/tf_obj_driver_machinegun_shared.h"
    "../game_shared/tf2/tf_obj_manned_plasmagun.cpp"
    "../game_shared/tf2/tf_obj_manned_plasmagun.h"
    "../game_shared/tf2/tf_obj_manned_plasmagun_shared.cpp"
    "../game_shared/tf2/tf_obj_manned_plasmagun_shared.h"
    "../game_shared/tf2/tf_playeranimstate.h"
    "../game_shared/tf2/tf_shareddefs.cpp"
    "../game_shared/tf2/tf_shield_mobile_shared.cpp"
    "../game_shared/tf2/tf_usermessages.cpp"
    "../game_shared/tf2/tfclassdata_shared.cpp"
    "../game_shared/tf2/tfclassdata_shared.h"
    "../game_shared/tf2/weapon_arcwelder.cpp"
    "../game_shared/tf2/weapon_basecombatobject.cpp"
    "../game_shared/tf2/weapon_basecombatobject.h"
    "../game_shared/tf2/weapon_builder.cpp"
    "../game_shared/tf2/weapon_builder.h"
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
    "../game_shared/tf2/weapon_limpetmine.h"
    "../game_shared/tf2/weapon_minigun.cpp"
    "../game_shared/tf2/weapon_obj_empgenerator.cpp"
    "../game_shared/tf2/weapon_obj_rallyflag.cpp"
    "../game_shared/tf2/weapon_objectselection.cpp"
    "../game_shared/tf2/weapon_objectselection.h"
    "../game_shared/tf2/weapon_plasmarifle.cpp"
    "../game_shared/tf2/weapon_repairgun.cpp"
    "../game_shared/tf2/weapon_repairgun.h"
    "../game_shared/tf2/weapon_rocketlauncher.cpp"
    "../game_shared/tf2/weapon_rocketlauncher.h"
    "../game_shared/tf2/weapon_shield.cpp"
    "../game_shared/tf2/weapon_shield.h"
    "../game_shared/tf2/weapon_shieldgrenade.cpp"
    "../game_shared/tf2/weapon_twohandedcontainer.cpp"
    "../game_shared/tf2/weapon_twohandedcontainer.h"
    "../game_shared/tf_reconvars.cpp"
    "../game_shared/tf_reconvars.h"
    "../game_shared/tf_shareddefs.h"
    "../game_shared/tf_shieldshared.cpp"
    "../game_shared/tf_shieldshared.h"
    "../game_shared/tf_tacticalmap.cpp"
    "../game_shared/tf_vehicleshared.h"
    "../game_shared/touchlink.h"
    "BasePropDoor.h"
    "cplane.h"
    "CRagdollMagnet.h"
    "EntityFlame.h"
    "envmicrophone.h"
    "h_cycler.h"
    #"hl1_dll/hl1_weapon_handgrenade.h"
    "hl2_dll/basehlcombatweapon.h"
    "hl2_dll/grenade_hopwire.h"
    "hl2_dll/npc_vehicledriver.h"
    "hl2_dll/vehicle_crane.h"
    "hl2_dll/weapon_physcannon.h"
    "iscorer.h"
    "spark.h"
    "tf2_dll/basecombatcharacter_tf2.cpp"
    "tf2_dll/bot_base.cpp"
    "tf2_dll/controlzone.cpp"
    "tf2_dll/controlzone.h"
    "tf2_dll/demo_entities.cpp"
    "tf2_dll/entity_burn_effect.cpp"
    "tf2_dll/entity_burn_effect.h"
    "tf2_dll/env_fallingrocks.cpp"
    "tf2_dll/env_meteor.cpp"
    "tf2_dll/env_meteor.h"
    "tf2_dll/fire_damage_mgr.cpp"
    "tf2_dll/fire_damage_mgr.h"
    "tf2_dll/gasoline_blob.cpp"
    "tf2_dll/gasoline_blob.h"
    "tf2_dll/info_act.cpp"
    "tf2_dll/info_act.h"
    "tf2_dll/info_add_resources.cpp"
    "tf2_dll/info_buildpoint.cpp"
    "tf2_dll/info_buildpoint.h"
    "tf2_dll/info_customtech.cpp"
    "tf2_dll/info_customtech.h"
    "tf2_dll/info_input_playsound.cpp"
    "tf2_dll/info_input_resetbanks.cpp"
    "tf2_dll/info_input_resetobjects.cpp"
    "tf2_dll/info_input_respawnplayers.cpp"
    "tf2_dll/info_minimappulse.cpp"
    "tf2_dll/info_output_team.cpp"
    "tf2_dll/info_vehicle_bay.cpp"
    "tf2_dll/info_vehicle_bay.h"
    "tf2_dll/mapdata_server.cpp"
    "tf2_dll/menu_base.cpp"
    "tf2_dll/menu_base.h"
    "tf2_dll/mortar_round.cpp"
    "tf2_dll/npc_bug_builder.cpp"
    "tf2_dll/npc_bug_builder.h"
    "tf2_dll/npc_bug_hole.cpp"
    "tf2_dll/npc_bug_hole.h"
    "tf2_dll/npc_bug_warrior.cpp"
    "tf2_dll/npc_bug_warrior.h"
    "tf2_dll/order_assist.cpp"
    "tf2_dll/order_assist.h"
    "tf2_dll/order_buildsentrygun.cpp"
    "tf2_dll/order_buildsentrygun.h"
    "tf2_dll/order_buildshieldwall.cpp"
    "tf2_dll/order_buildshieldwall.h"
    "tf2_dll/order_events.cpp"
    "tf2_dll/order_events.h"
    "tf2_dll/order_heal.cpp"
    "tf2_dll/order_heal.h"
    "tf2_dll/order_helpers.cpp"
    "tf2_dll/order_helpers.h"
    "tf2_dll/order_killmortarguy.cpp"
    "tf2_dll/order_killmortarguy.h"
    "tf2_dll/order_mortar_attack.cpp"
    "tf2_dll/order_mortar_attack.h"
    "tf2_dll/order_player.cpp"
    "tf2_dll/order_player.h"
    "tf2_dll/order_repair.cpp"
    "tf2_dll/order_repair.h"
    "tf2_dll/order_resourcepump.cpp"
    "tf2_dll/order_resourcepump.h"
    "tf2_dll/order_resupply.cpp"
    "tf2_dll/order_resupply.h"
    "tf2_dll/orders.cpp"
    "tf2_dll/orders.h"
    "tf2_dll/ragdoll_shadow.cpp"
    "tf2_dll/ragdoll_shadow.h"
    "tf2_dll/resource_chunk.cpp"
    "tf2_dll/resource_chunk.h"
    "tf2_dll/sensor_tf_team.cpp"
    "tf2_dll/team_messages.cpp"
    "tf2_dll/team_messages.h"
    "tf2_dll/tf2_eventlog.cpp"
    "tf2_dll/tf_ai_hint.h"
    "tf2_dll/tf_basecombatweapon.cpp"
    "tf2_dll/tf_basecombatweapon.h"
    "tf2_dll/tf_basefourwheelvehicle.cpp"
    "tf2_dll/tf_basefourwheelvehicle.h"
    "tf2_dll/tf_client.cpp"
    "tf2_dll/tf_filters.cpp"
    "tf2_dll/tf_flare.cpp"
    "tf2_dll/tf_flare.h"
    "tf2_dll/tf_func_construction_yard.cpp"
    "tf2_dll/tf_func_construction_yard.h"
    "tf2_dll/tf_func_mass_teleport.cpp"
    "tf2_dll/tf_func_mass_teleport.h"
    "tf2_dll/tf_func_no_build.cpp"
    "tf2_dll/tf_func_no_build.h"
    "tf2_dll/tf_func_resource.cpp"
    "tf2_dll/tf_func_resource.h"
    "tf2_dll/tf_func_weldable_door.cpp"
    "tf2_dll/tf_func_weldable_door.h"
    "tf2_dll/tf_hintmanager.cpp"
    "tf2_dll/tf_hintmanager.h"
    "tf2_dll/tf_obj.cpp"
    "tf2_dll/tf_obj.h"
    "tf2_dll/tf_obj_armor_upgrade.cpp"
    "tf2_dll/tf_obj_armor_upgrade.h"
    "tf2_dll/tf_obj_barbed_wire.cpp"
    "tf2_dll/tf_obj_barbed_wire.h"
    "tf2_dll/tf_obj_buff_station.cpp"
    "tf2_dll/tf_obj_buff_station.h"
    "tf2_dll/tf_obj_bunker.cpp"
    "tf2_dll/tf_obj_bunker.h"
    "tf2_dll/tf_obj_dragonsteeth.cpp"
    "tf2_dll/tf_obj_dragonsteeth.h"
    "tf2_dll/tf_obj_empgenerator.cpp"
    "tf2_dll/tf_obj_empgenerator.h"
    "tf2_dll/tf_obj_explosives.cpp"
    "tf2_dll/tf_obj_manned_missilelauncher.cpp"
    "tf2_dll/tf_obj_manned_missilelauncher.h"
    "tf2_dll/tf_obj_manned_shield.cpp"
    "tf2_dll/tf_obj_mapdefined.cpp"
    "tf2_dll/tf_obj_mapdefined.h"
    "tf2_dll/tf_obj_mcv_selection_panel.cpp"
    "tf2_dll/tf_obj_mcv_selection_panel.h"
    "tf2_dll/tf_obj_mortar.cpp"
    "tf2_dll/tf_obj_mortar.h"
    "tf2_dll/tf_obj_powerpack.cpp"
    "tf2_dll/tf_obj_powerpack.h"
    "tf2_dll/tf_obj_rallyflag.cpp"
    "tf2_dll/tf_obj_rallyflag.h"
    "tf2_dll/tf_obj_resourcepump.cpp"
    "tf2_dll/tf_obj_resourcepump.h"
    "tf2_dll/tf_obj_respawn_station.cpp"
    "tf2_dll/tf_obj_respawn_station.h"
    "tf2_dll/tf_obj_resupply.cpp"
    "tf2_dll/tf_obj_resupply.h"
    "tf2_dll/tf_obj_sandbag_bunker.cpp"
    "tf2_dll/tf_obj_sandbag_bunker.h"
    "tf2_dll/tf_obj_selfheal.cpp"
    "tf2_dll/tf_obj_selfheal.h"
    "tf2_dll/tf_obj_sentrygun.cpp"
    "tf2_dll/tf_obj_sentrygun.h"
    "tf2_dll/tf_obj_shieldwall.cpp"
    "tf2_dll/tf_obj_shieldwall.h"
    "tf2_dll/tf_obj_tower.cpp"
    "tf2_dll/tf_obj_tower.h"
    "tf2_dll/tf_obj_tunnel.cpp"
    "tf2_dll/tf_obj_vehicleboost.cpp"
    "tf2_dll/tf_obj_vehicleboost.h"
    "tf2_dll/tf_player.cpp"
    "tf2_dll/tf_player.h"
    "tf2_dll/tf_player_death.cpp"
    "tf2_dll/tf_player_resource.cpp"
    "tf2_dll/tf_player_resource.h"
    "tf2_dll/tf_playerclass.cpp"
    "tf2_dll/tf_playerclass.h"
    "tf2_dll/tf_playerlocaldata.cpp"
    "tf2_dll/tf_playerlocaldata.h"
    "tf2_dll/tf_shield.cpp"
    "tf2_dll/tf_shield.h"
    "tf2_dll/tf_shield_flat.cpp"
    "tf2_dll/tf_shield_flat.h"
    "tf2_dll/tf_shieldgrenade.cpp"
    "tf2_dll/tf_shieldgrenade.h"
    "tf2_dll/tf_stats.cpp"
    "tf2_dll/tf_stats.h"
#    "tf2_dll/tf_stressentities.cpp"
    "tf2_dll/tf_team.cpp"
    "tf2_dll/tf_team.h"
    "tf2_dll/tf_teamspawnpoint.h"
    "tf2_dll/tf_vehicle_battering_ram.cpp"
    "tf2_dll/tf_vehicle_battering_ram.h"
    "tf2_dll/tf_vehicle_flatbed.cpp"
    "tf2_dll/tf_vehicle_flatbed.h"
    "tf2_dll/tf_vehicle_mortar.cpp"
    "tf2_dll/tf_vehicle_mortar.h"
    "tf2_dll/tf_vehicle_motorcycle.cpp"
    "tf2_dll/tf_vehicle_siege_tower.cpp"
    "tf2_dll/tf_vehicle_siege_tower.h"
    "tf2_dll/tf_vehicle_tank.cpp"
    "tf2_dll/tf_vehicle_tank.h"
    "tf2_dll/tf_vehicle_teleport_station.cpp"
    "tf2_dll/tf_vehicle_teleport_station.h"
    "tf2_dll/tf_vehicle_wagon.cpp"
    "tf2_dll/tf_vehicle_wagon.h"
    "tf2_dll/tf_walker_base.cpp"
    "tf2_dll/tf_walker_base.h"
    "tf2_dll/tf_walker_ministrider.cpp"
    "tf2_dll/tf_walker_ministrider.h"
    "tf2_dll/tf_walker_strider.cpp"
    "tf2_dll/tf_walker_strider.h"
    "tf2_dll/trigger_fall.cpp"
    "tf2_dll/trigger_skybox.cpp"
    "vehicle_sounds.h"
)
source_group("Source Files\\TF2 DLL" FILES ${Source_Files__TF2_DLL})

set(Source_Files__TF2_DLL__TF2_Classes
    "tf2_dll/tf_class_commando.cpp"
    "tf2_dll/tf_class_commando.h"
    "tf2_dll/tf_class_defender.cpp"
    "tf2_dll/tf_class_defender.h"
    "tf2_dll/tf_class_escort.cpp"
    "tf2_dll/tf_class_escort.h"
    "tf2_dll/tf_class_infiltrator.cpp"
    "tf2_dll/tf_class_infiltrator.h"
    "tf2_dll/tf_class_medic.cpp"
    "tf2_dll/tf_class_medic.h"
    "tf2_dll/tf_class_pyro.cpp"
    "tf2_dll/tf_class_pyro.h"
    "tf2_dll/tf_class_recon.cpp"
    "tf2_dll/tf_class_recon.h"
    "tf2_dll/tf_class_sapper.cpp"
    "tf2_dll/tf_class_sapper.h"
    "tf2_dll/tf_class_sniper.cpp"
    "tf2_dll/tf_class_sniper.h"
    "tf2_dll/tf_class_support.cpp"
    "tf2_dll/tf_class_support.h"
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
    "../game_shared/tf_gamemovement.h"
    "../game_shared/tf_movedata.h"
    "tf2_dll/tf_playermove.cpp"
)
source_group("Source Files\\TF2 DLL\\TF2 Movement" FILES ${Source_Files__TF2_DLL__TF2_Movement})

set(Source_Files__temporary_entities
    "../game_shared/SpriteTrail.cpp"
    "../game_shared/usermessages.cpp"
    "basetempentity.cpp"
    "cplane.cpp"
    "event_tempentity_tester.cpp"
    "hl2_dll/antlion_dust.h"
    "movie_explosion.cpp"
    "particle_fire.cpp"
    "particle_smokegrenade.cpp"
    "plasma.cpp"
    "plasma.h"
    "smoke_trail.cpp"
    "smoke_trail.h"
    "smokestack.cpp"
    "smokestack.h"
    "steamjet.cpp"
    "steamjet.h"
    "te.cpp"
    "te.h"
    "te_armorricochet.cpp"
    "te_basebeam.cpp"
    "te_basebeam.h"
    "te_beamentpoint.cpp"
    "te_beaments.cpp"
    "te_beamlaser.cpp"
    "te_beampoints.cpp"
    "te_beamring.cpp"
    "te_beamringpoint.cpp"
    "te_beamspline.cpp"
    "te_bloodsprite.cpp"
    "te_bloodstream.cpp"
    "te_breakmodel.cpp"
    "te_bspdecal.cpp"
    "te_bubbles.cpp"
    "te_bubbletrail.cpp"
    "te_decal.cpp"
    "te_dynamiclight.cpp"
    "te_energysplash.cpp"
    "te_explosion.cpp"
    "te_fizz.cpp"
    "te_fogripple.cpp"
    "te_footprintdecal.cpp"
    "te_glassshatter.cpp"
    "te_glowsprite.cpp"
    "te_impact.cpp"
    "te_killplayerattachments.cpp"
    "te_largefunnel.cpp"
    "te_muzzleflash.cpp"
    "te_particlesystem.cpp"
    "te_particlesystem.h"
    "te_playerdecal.cpp"
    "te_showline.cpp"
    "te_smoke.cpp"
    "te_sparks.cpp"
    "te_sprite.cpp"
    "te_spritespray.cpp"
    "te_textmessage.cpp"
    "te_worlddecal.cpp"
)
source_group("Source Files\\temporary entities" FILES ${Source_Files__temporary_entities})

set(ALL_FILES
    ${Data_files}
    ${Header_Files}
    ${Source_Files}
    ${Source_Files__HL2_DLL}
    ${Source_Files__Precompiled_Header}
    ${Source_Files__TF2_DLL}
    ${Source_Files__TF2_DLL__TF2_Classes}
    ${Source_Files__TF2_DLL__TF2_Movement}
    ${Source_Files__temporary_entities}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} SHARED ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Game Projects/Servers")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/cbase.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "server"
        TARGET_NAME_RELEASE  "server"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/Debug_tf2"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/Release_tf2"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/./Debug_hl2"
        ARCHIVE_OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/./Release_tf2"
    )
endif()
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_NAME_DEBUG    "server"
        ARCHIVE_OUTPUT_NAME_RELEASE  "server"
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
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_physics;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_collision;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_controller;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_utility;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_surface_manager;"
            "${CMAKE_CURRENT_SOURCE_DIR}/ivp;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_compact_builder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../statemachine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/tf2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared/tf2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/tf2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls/tf2_dll"
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_physics;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_collision;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_controller;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_utility;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_surface_manager;"
            "${CMAKE_CURRENT_SOURCE_DIR}/ivp;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../ivp/ivp_compact_builder;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../statemachine;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared/tf2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../game_shared/tf2;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../public;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../game_shared;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../utils/common;"
            "${CMAKE_CURRENT_SOURCE_DIR}/.;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls;"
            "${CMAKE_CURRENT_SOURCE_DIR}/tf2_dll;"
            "${CMAKE_CURRENT_SOURCE_DIR}/../../dlls/tf2_dll"
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "TF2_DLL;"
            "_DEBUG;"
            "fopen=dont_use_fopen;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
            "_WIN32;"
            "PROTECTED_THINGS_ENABLE;"
            "_CRT_SECURE_NO_WARNINGS"
        ">"
        "$<$<CONFIG:Release>:"
            "TF2_DLL;"
            "NDEBUG;"
            "GAME_DLL;"
            "sprintf=use_Q_snprintf_instead_of_sprintf;"
            "_WINDOWS;"
            "VECTOR;"
            "strncpy=use_Q_strncpy_instead;"
            "_snprintf=use_Q_snprintf_instead;"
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
    source_file_compile_options(../common/keyframe/keyframe.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoactor.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreochannel.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoevent.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/choreoscene.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../game_shared/tf2/weapon_arcwelder.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/dt_send.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/editor_sendcommand.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/keyvalues.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(../public/server_class.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(h_export.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(init_factory.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(mapentities.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(sendproxy.cpp ${FILE_CL_OPTIONS})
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
    source_file_compile_options(textstatsmgr.cpp ${FILE_CL_OPTIONS})
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            /DEBUG:FULL
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO;
                /DEBUG;
                /SAFESEH:NO;
                /SUBSYSTEM:WINDOWS;
                /INCREMENTAL
            >
            $<$<CONFIG:Release>:
                /NODEFAULTLIB:LIBCD;
                /NOLOGO;
                /DEBUG;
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
        OUTPUT "..\\..\\tf2\\bin\\server.dll;..\\..\\tf2\\bin\\server.pdb;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\tf2\\bin\\server.dll attrib -r ..\\..\\tf2\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\tf2\\bin\\server.dll
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\server.pdb"
        COMMAND  $<CONFIG:Release> if exist ..\\..\\tf2\\bin\\server.dll attrib -r ..\\..\\tf2\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}server.dll" copy "${OUTPUT_DIRECTORY}server.dll" ..\\..\\tf2\\bin\\server.dll
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" "..\\..\\tf2\\bin\\server.pdb"
        COMMENT "Copying to tf2"
    )
endif()

################################################################################
# Dependencies
################################################################################
add_dependencies(${PROJECT_NAME}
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

