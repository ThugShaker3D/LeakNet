include_guard( GLOBAL )

set( SERVER_BASE_SOURCE_FILES )
BEGIN_SRC( SERVER_BASE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/common/KeyFrame/keyframe.cpp" # Noprecomp?

			"${SRCDIR}/game_shared/activitylist.cpp"
			"${SRCDIR}/game_shared/ammodef.cpp"
			"${SRCDIR}/game_shared/animation.cpp"
			"${SRCDIR}/game_shared/basecombatcharacter_shared.cpp"
			"${SRCDIR}/game_shared/basecombatweapon_shared.cpp"
			"${SRCDIR}/game_shared/baseentity_shared.cpp"
			"${SRCDIR}/game_shared/basegrenade_shared.cpp"
			"${SRCDIR}/game_shared/baseparticleentity.cpp"
			"${SRCDIR}/game_shared/baseplayer_shared.cpp"
			"${SRCDIR}/game_shared/baseviewmodel_shared.cpp"
			"${SRCDIR}/game_shared/beam_shared.cpp"
			"${SRCDIR}/game_shared/bone_setup.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/choreoactor.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/choreochannel.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/choreoevent.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/choreoscene.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/collisionproperty.cpp"
			"${SRCDIR}/game_shared/decals.cpp"
			"${SRCDIR}/game_shared/effect_dispatch_data.cpp"
			"${SRCDIR}/game_shared/ehandle.cpp"
			"${SRCDIR}/game_shared/entitylist_base.cpp"
			"${SRCDIR}/game_shared/env_wind_shared.cpp"
			"${SRCDIR}/game_shared/gamemovement.cpp"
			"${SRCDIR}/game_shared/gamerules.cpp"
			"${SRCDIR}/game_shared/gamestringpool.cpp"
			"${SRCDIR}/game_shared/gamevars_shared.cpp"
			"${SRCDIR}/game_shared/igamesystem.cpp"
			"${SRCDIR}/game_shared/interval.cpp"
			"${SRCDIR}/game_shared/movevars_shared.cpp"
			"${SRCDIR}/game_shared/multiplay_gamerules.cpp"
			"${SRCDIR}/game_shared/physics_main_shared.cpp"
			"${SRCDIR}/game_shared/physics_saverestore.cpp"
			"${SRCDIR}/game_shared/physics_shared.cpp"
			"${SRCDIR}/game_shared/precache_register.cpp"
			"${SRCDIR}/game_shared/predictableid.cpp"
			"${SRCDIR}/game_shared/ragdoll_shared.cpp"
			"${SRCDIR}/game_shared/rope_helpers.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/saverestore.cpp"
			"${SRCDIR}/game_shared/sheetsimulator.cpp" # Noprecomp?
			"${SRCDIR}/game_shared/singleplay_gamerules.cpp"
			"${SRCDIR}/game_shared/SoundEmitterSystem.cpp"
			"${SRCDIR}/game_shared/SoundEmitterSystemBase.cpp"
			"${SRCDIR}/game_shared/soundenvelope.cpp"
			"${SRCDIR}/game_shared/Sprite.cpp"
			"${SRCDIR}/game_shared/takedamageinfo.cpp"
			"${SRCDIR}/game_shared/teamplay_gamerules.cpp"
			"${SRCDIR}/game_shared/test_ehandle.cpp"
			"${SRCDIR}/game_shared/usermessages.cpp"
			"${SRCDIR}/game_shared/util_shared.cpp"
			"${SRCDIR}/game_shared/voice_gamemgr.cpp"
			"${SRCDIR}/game_shared/weapon_parse.cpp"
			"${SRCDIR}/game_shared/weapon_parse_default.cpp" # !CSTRIKE

			"${SRCDIR}/public/bitbuf.cpp" # Noprecomp?
			"${SRCDIR}/public/characterset.cpp" # Noprecomp?
			"${SRCDIR}/public/checksum_crc.cpp" # Noprecomp?
			"${SRCDIR}/public/CollisionUtils.cpp" # Noprecomp?
			"${SRCDIR}/public/convar.cpp" # Noprecomp?
			"${SRCDIR}/public/dt_send.cpp" # Noprecomp?
			"${SRCDIR}/public/Editor_SendCommand.cpp" # Noprecomp?
			"${SRCDIR}/public/filesystem_helpers.cpp" # Noprecomp?
			"${SRCDIR}/public/interface.cpp" # Noprecomp?
			"${SRCDIR}/public/KeyValues.cpp" # Noprecomp?
			"${SRCDIR}/public/Mathlib.cpp" # Noprecomp?
			"${SRCDIR}/public/measure_section.cpp" # Noprecomp?
			"${SRCDIR}/public/MemPool.cpp" # Noprecomp?
			"${SRCDIR}/public/mem_fgets.cpp" # Noprecomp?
			"${SRCDIR}/public/networkvar.cpp" # Noprecomp?
			"${SRCDIR}/public/rope_physics.cpp" # Noprecomp?
			"${SRCDIR}/public/server_class.cpp" # Noprecomp?
			"${SRCDIR}/public/simple_physics.cpp" # Noprecomp?
			"${SRCDIR}/public/StringPool.cpp"
			"${SRCDIR}/public/StringRegistry.cpp" # Noprecomp?
			#"${SRCDIR}/public/tier0/memoverride.cpp" # Noprecomp?
			"${SRCDIR}/public/UserCmd.cpp"
			"${SRCDIR}/public/UtlBuffer.cpp" # Noprecomp?
			"${SRCDIR}/public/utlsymbol.cpp" # Noprecomp?
			"${SRCDIR}/public/vmatrix.cpp" # Noprecomp?

			"actanimating.cpp"
			"AI_Activity.cpp"
			"AI_BaseActor.cpp"
			"AI_BaseHumanoid.cpp"
			"AI_BaseHumanoid_Movement.cpp"
			"AI_BaseNPC.cpp"
			"AI_BaseNPC_Flyer.cpp"
			"AI_BaseNPC_Flyer_New.cpp"
			"AI_BaseNPC_Movement.cpp"
			"ai_basenpc_physicsflyer.cpp"
			"AI_BaseNPC_Schedule.cpp"
			"AI_BaseNPC_Squad.cpp"
			"AI_Behavior.cpp"
			"ai_behavior_assault.cpp"
			"AI_Behavior_Follow.cpp"
			"AI_Behavior_Lead.cpp"
			"AI_Behavior_Standoff.cpp"
			"AI_ConCommands.cpp"
			"AI_Condition.cpp"
			"AI_Criteria.cpp"
			"AI_Default.cpp"
			"AI_DynamicLink.cpp"
			"AI_GoalEntity.cpp"
			"AI_Hint.cpp"
			"AI_Hull.cpp"
			"AI_InitUtils.cpp"
			"AI_Link.cpp"
			"AI_LocalNavigator.cpp"
			"AI_Memory.cpp"
			"AI_Motor.cpp"
			"AI_MoveProbe.cpp"
			"AI_MoveShoot.cpp"
			"AI_MoveSolver.cpp"
			"AI_Namespaces.cpp"
			"AI_Navigator.cpp"
			"AI_Nav_Property.cpp"
			"AI_Network.cpp"
			"AI_NetworkManager.cpp"
			"AI_Node.cpp"
			"AI_Pathfinder.cpp"
			"AI_PlaneSolver.cpp"
			"AI_ResponseSystem.cpp"
			"AI_Route.cpp"
			"AI_SaveRestore.cpp"
			"AI_Schedule.cpp"
			"AI_ScriptConditions.cpp"
			"AI_Senses.cpp"
			"AI_Speech.cpp"
			"AI_Squad.cpp"
			"AI_SquadSlot.cpp"
			"AI_TacticalServices.cpp"
			"AI_Task.cpp"
			"ai_trackpather.cpp"
			"ai_utils.cpp"
			"AI_Waypoint.cpp"
			"animating.cpp"
			"BaseAnimatingOverlay.cpp"
			"BaseCombatCharacter.cpp"
			"basecombatweapon.cpp"
			"BaseEntity.cpp"
			"BaseFlex.cpp"
			"basegrenade_concussion.cpp" # !CSTRIKE
			"basegrenade_contact.cpp" # !CSTRIKE
			"basegrenade_timed.cpp" # !CSTRIKE
			"basenetworkable.cpp"
			"BaseViewModel.cpp"
			"base_transmit_proxy.cpp"
			"BitString.cpp"
			"bmodels.cpp"
			"buttons.cpp"
			"cbase.cpp"
			"client.cpp"
			"ControlEntities.cpp"
			"CRagdollMagnet.cpp"
			"CTerrainMorph.cpp" # !TF2
			"damagemodifier.cpp"
			"doors.cpp"
			"dynamiclight.cpp"
			"effects.cpp"
			"EffectsServer.cpp"
			"EntityFlame.cpp"
			"EntityList.cpp"
			"EnvBeam.cpp"
			"EnvFade.cpp"
			"EnvLaser.cpp"
			"EnvMessage.cpp"
			"EnvMicrophone.cpp"
			"EnvShake.cpp"
			"EnvSpark.cpp"
			"env_entity_maker.cpp"
			"env_screenoverlay.cpp"
			"env_texturetoggle.cpp"
			"env_zoom.cpp"
			"EventLog.cpp"
			"explode.cpp"
			"filters.cpp"
			"fire.cpp"
			"fire_smoke.cpp"
			"fogcontroller.cpp"
			"fourwheelvehiclephysics.cpp"
			"func_areaportal.cpp"
			"func_areaportalbase.cpp"
			"func_areaportalwindow.cpp"
			"func_break.cpp"
			"func_breakablesurf.cpp"
			"func_dust.cpp"
			"func_lod.cpp"
			"func_movelinear.cpp"
			"func_occluder.cpp"
			"func_smokevolume.cpp"
			"game.cpp"
			"GameInterface.cpp"
			"gametrace_dll.cpp"
			"game_ui.cpp"
			"genericactor.cpp"
			"genericmonster.cpp"
			"Gib.cpp"
			"globals.cpp"
			"globalstate.cpp"
			"GrenadeThrown.cpp" # !CSTRIKE
			"GunTarget.cpp"
			"hierarchy.cpp"
			"h_ai.cpp"
			"h_cycler.cpp" # !CSTRIKE
			"h_export.cpp" # Noprecomp?
			"init_factory.cpp" # Noprecomp?
			"Intermission.cpp"
			"item_world.cpp"
			"lightglow.cpp"
			"lights.cpp"
			"LogicAuto.cpp"
			"LogicEntities.cpp"
			"LogicRelay.cpp"
			"logic_navigation.cpp"
			"mapentities.cpp" # Noprecomp?
			"maprules.cpp"
			"message_entity.cpp"
			"ModelEntities.cpp"
			"monstermaker.cpp" # !CSTRIKE && !HL1
			"movehelper_server.cpp"
			"Movement.cpp"
			"NDebugOverlay.cpp"
			"netstatemgr.cpp"
			"npc_Talker.cpp"
			"particle_light.cpp"
			"pathcorner.cpp"
			"physconstraint.cpp"
			"physgun.cpp" # !CSTRIKE && !TF2
			"physics.cpp"
			"physics_bone_follower.cpp"
			"physics_cannister.cpp"
			"physics_fx.cpp"
			"physics_impact_damage.cpp"
			"physics_main.cpp"
			"physics_prop_ragdoll.cpp"
			"physobj.cpp"
			"phys_controller.cpp"
			"plats.cpp"
			"player.cpp"
			"playerlocaldata.cpp"
			"player_command.cpp"
			"player_lagcompensation.cpp"
			"player_resource.cpp"
			"PointAngleSensor.cpp"
			"PointAngularVelocitySensor.cpp"
			"PointHurt.cpp"
			"PointTeleport.cpp"
			"point_playermoveconstraint.cpp"
			"point_template.cpp"
			"props.cpp"
			"recipientfilter.cpp"
			"rope.cpp"
			"saverestore_gamedll.cpp"
			"SceneEntity.cpp"
			"scripted.cpp"
			"ScriptedTarget.cpp"
			"sendproxy.cpp" # Noprecomp?
			"shadowcontrol.cpp"
			"simtimer.cpp"
			"SkyCamera.cpp"
			"sound.cpp"
			"soundent.cpp"
			"splash.cpp"
			"subs.cpp"
			"sun.cpp"
			"tanktrain.cpp"
			"te_effect_dispatch.cpp"
			"team.cpp"
			"team_spawnpoint.cpp"
			"TemplateEntities.cpp"
			"tempmonster.cpp"
			"terrainmodmgr.cpp"
			"testfunctions.cpp"
			"TestTraceline.cpp"
			"test_proxytoggle.cpp"
			"test_stressentities.cpp"
			"textstatsmgr.cpp" # Noprecomp?
			"triggers.cpp"
			"util.cpp"
			"variant_t.cpp"
			"vguiscreen.cpp"
			"WCEdit.cpp"
			"world.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Precompiled Header"
		SOURCES
		#{
			"stdafx.cpp" # Create precomp: cbase.h
		#}
	)

	SRC_GRP(
		SUBGROUP "temporary entities"
		SOURCES
		#{
			"hl2_dll/antlion_dust.cpp" # !CSTRIKE && !TF2
			"hl2_dll/antlion_dust.h"
			"hl2_dll/assassin_smoke.cpp" # !CSTRIKE && !TF2
			"hl2_dll/assassin_smoke.h" # !TF2
			"basetempentity.cpp"
			"cplane.cpp"
			"event_tempentity_tester.cpp"
			"movie_explosion.cpp"
			"particle_fire.cpp"
			"particle_smokegrenade.cpp"
			"plasma.cpp"
			"plasma.h"
			"hl2_dll/rotorwash.cpp" # !CSTRIKE && !TF2
			"hl2_dll/rotorwash.h" # !CSTRIKE && !TF2
			"smoke_trail.cpp" # !CSTRIKE
			"smoke_trail.h"
			"SmokeStack.cpp"
			"SmokeStack.h"
			"${SRCDIR}/game_shared/SpriteTrail.cpp"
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
			"te_GlassShatter.cpp"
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
		#}
	)

	SRC_GRP(
		SUBGROUP "TF2 DLL"
		SOURCES
		#{
			"tf2_dll/bot_base.h"
			"tf2_dll/mortar_round.h"
			"tf2_dll/tf_func_construction_yard.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_func_mass_teleport.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_armor_upgrade.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_barbed_wire.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_buff_station.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_bunker.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_manned_missilelauncher.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_obj_mcv_selection_panel.h"
			"${SRCDIR}/game_shared/tf2/tf_playeranimstate.h"
			"tf2_dll/tf_obj_sandbag_bunker.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_vehicle_tank.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_vehicle_teleport_station.h" # !CSTRIKE && !HL1
			"tf2_dll/tf_walker_base.h"
			"tf2_dll/tf_walker_ministrider.h"
			"tf2_dll/tf_walker_strider.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "TF2 DLL//TF2 Movement"
		SOURCES
		#{
			"${SRCDIR}/game_shared/tf2/tf_gamemovement_sapper.h" # !CSTRIKE && !HL1
		#}
	)
END_SRC( SERVER_BASE_SOURCE_FILES "Source Files" )

set( SERVER_BASE_HEADER_FILES )
BEGIN_SRC( SERVER_BASE_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/common/KeyFrame/keyframe.h"

			"${SRCDIR}/game_shared/activitylist.h"
			"${SRCDIR}/game_shared/ai_activity.h"
			"${SRCDIR}/game_shared/ammodef.h"
			"${SRCDIR}/game_shared/animation.h"
			"${SRCDIR}/game_shared/basecombatweapon_shared.h"
			"${SRCDIR}/game_shared/baseentity_shared.h"
			"${SRCDIR}/game_shared/basegrenade_shared.h"
			"${SRCDIR}/game_shared/baseparticleentity.h"
			"${SRCDIR}/game_shared/baseplayer_shared.h"
			"${SRCDIR}/game_shared/baseviewmodel_shared.h"
			"${SRCDIR}/game_shared/beam_flags.h"
			"${SRCDIR}/game_shared/beam_shared.h"
			"${SRCDIR}/game_shared/bone_setup.h"
			"${SRCDIR}/game_shared/choreoactor.h"
			"${SRCDIR}/game_shared/choreochannel.h"
			"${SRCDIR}/game_shared/choreoevent.h"
			"${SRCDIR}/game_shared/choreoscene.h"
			"${SRCDIR}/game_shared/collisionproperty.h"
			"${SRCDIR}/game_shared/decals.h"
			"${SRCDIR}/game_shared/effect_dispatch_data.h"
			"${SRCDIR}/game_shared/ehandle.h"
			"${SRCDIR}/game_shared/entitylist_base.h"
			"${SRCDIR}/game_shared/env_wind_shared.h"
			"${SRCDIR}/game_shared/ExpressionSample.h"
			"${SRCDIR}/game_shared/func_dust_shared.h"
			"${SRCDIR}/game_shared/gamemovement.h"
			"${SRCDIR}/game_shared/gamerules.h"
			"${SRCDIR}/game_shared/gamestringpool.h"
			"${SRCDIR}/game_shared/gamevars_shared.h"
			"${SRCDIR}/game_shared/hl2_player_shared.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/hl2_shareddefs.h" # !CSTRIKE && !TF2
			"${SRCDIR}/game_shared/hl_movedata.h" # !CSTRIKE && !TF2
			"${SRCDIR}/game_shared/ichoreoeventcallback.h"
			"${SRCDIR}/game_shared/IEffects.h"
			"${SRCDIR}/game_shared/igamesystem.h"
			"${SRCDIR}/game_shared/imovehelper.h"
			"${SRCDIR}/game_shared/interval.h"
			"${SRCDIR}/game_shared/in_buttons.h"
			"${SRCDIR}/game_shared/ipredictionsystem.h"
			"${SRCDIR}/game_shared/iscenetokenprocessor.h"
			"${SRCDIR}/game_shared/itempents.h"
			"${SRCDIR}/game_shared/IVehicle.h"
			"${SRCDIR}/game_shared/movevars_shared.h"
			"${SRCDIR}/game_shared/multiplay_gamerules.h"
			"${SRCDIR}/game_shared/npcevent.h"
			"${SRCDIR}/game_shared/physics_saverestore.h"
			"${SRCDIR}/game_shared/physics_shared.h"
			"${SRCDIR}/game_shared/playernet_vars.h"
			"${SRCDIR}/game_shared/precache_register.h"
			"${SRCDIR}/game_shared/predictableid.h"
			"${SRCDIR}/game_shared/predictable_entity.h"
			"${SRCDIR}/game_shared/predictioncopy.h"
			"${SRCDIR}/game_shared/ragdoll_shared.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/rope_helpers.h"
			"${SRCDIR}/game_shared/saverestore.h"
			"${SRCDIR}/game_shared/saverestore_bitstring.h"
			"${SRCDIR}/game_shared/saverestore_utlsymbol.h"
			"${SRCDIR}/game_shared/saverestore_utlvector.h"
			"${SRCDIR}/game_shared/scriptevent.h"
			"${SRCDIR}/game_shared/serial_entity.h"
			"${SRCDIR}/game_shared/shareddefs.h"
			"${SRCDIR}/game_shared/sharedInterface.h"
			"${SRCDIR}/game_shared/shared_classnames.h"
			"${SRCDIR}/game_shared/sheetsimulator.h"
			"${SRCDIR}/game_shared/singleplay_gamerules.h"
			"${SRCDIR}/game_shared/solidsetdefaults.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/SoundEmitterSystemBase.h"
			"${SRCDIR}/game_shared/soundenvelope.h"
			"${SRCDIR}/game_shared/Sprite.h"
			"${SRCDIR}/game_shared/SpriteTrail.h"
			"${SRCDIR}/game_shared/takedamageinfo.h"
			"${SRCDIR}/game_shared/teamplay_gamerules.h"
			"${SRCDIR}/game_shared/tempentity.h"
			"${SRCDIR}/game_shared/terrainmodmgr_shared.h"
			"${SRCDIR}/game_shared/tf2/baseobject_shared.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/basetfvehicle.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/env_laserdesignation.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/ihasbuildpoints.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/tf_obj_base_manned_gun.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/tf_obj_manned_plasmagun_shared.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/tf2/vehicle_mortar_shared.h"
			"${SRCDIR}/game_shared/touchlink.h" # !CSTRIKE && !HL1
			"${SRCDIR}/game_shared/usermessages.h"
			"${SRCDIR}/game_shared/util_shared.h"
			"${SRCDIR}/game_shared/voice_common.h"
			"${SRCDIR}/game_shared/voice_gamemgr.h"
			"${SRCDIR}/game_shared/vphysics_sound.h"
			"${SRCDIR}/game_shared/weapon_parse.h"

			"${SRCDIR}/public/amd3dx.h"
			"${SRCDIR}/public/appframework/IAppSystem.h"
			"${SRCDIR}/public/basehandle.h"
			"${SRCDIR}/public/basetypes.h"
			"${SRCDIR}/public/bitbuf.h"
			"${SRCDIR}/public/bitvec.h"
			"${SRCDIR}/public/BSPFILE.H"
			"${SRCDIR}/public/bspflags.h"
			"${SRCDIR}/public/bumpvects.h"
			"${SRCDIR}/public/characterset.h"
			"${SRCDIR}/public/checksum_crc.h"
			"${SRCDIR}/public/client_class.h"
			"${SRCDIR}/public/client_textmessage.h"
			"${SRCDIR}/public/cmodel.h"
			"${SRCDIR}/public/CollisionUtils.h"
			"${SRCDIR}/public/Color.h"
			"${SRCDIR}/public/commonmacros.h"
			"${SRCDIR}/public/const.h"
			"${SRCDIR}/public/convar.h"
			"${SRCDIR}/public/coordsize.h"
			"${SRCDIR}/public/customentity.h"
			"${SRCDIR}/public/datamap.h"
			"${SRCDIR}/public/dlight.h"
			"${SRCDIR}/public/dt_common.h"
			"${SRCDIR}/public/dt_recv.h"
			"${SRCDIR}/public/dt_send.h"
			"${SRCDIR}/public/edict.h"
			"${SRCDIR}/public/Editor_SendCommand.h"
			"${SRCDIR}/public/eiface.h"
			"${SRCDIR}/public/engine/ICollideable.h"
			"${SRCDIR}/public/engine/IEngineSound.h"
			"${SRCDIR}/public/engine/IEngineTrace.h"
			"${SRCDIR}/public/engine/IStaticPropMgr.h"
			"${SRCDIR}/public/engine/ivmodelinfo.h"
			"${SRCDIR}/public/event_flags.h"
			"${SRCDIR}/public/FileSystem.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/public/fmtstr.h"
			"${SRCDIR}/public/gametrace.h"
			"${SRCDIR}/public/globalvars_base.h"
			"${SRCDIR}/public/icliententity.h"
			"${SRCDIR}/public/iclientnetworkable.h"
			"${SRCDIR}/public/iclientrenderable.h"
			"${SRCDIR}/public/iclientunknown.h"
			"${SRCDIR}/public/icvar.h"
			"${SRCDIR}/public/igameevents.h"
			"${SRCDIR}/public/igamemovement.h"
			"${SRCDIR}/public/ihandleentity.h"
			"${SRCDIR}/public/INetworkStringTableServer.h"
			"${SRCDIR}/public/interface.h"
			"${SRCDIR}/public/irecipientfilter.h"
			"${SRCDIR}/public/isaverestore.h"
			"${SRCDIR}/public/iserverentity.h"
			"${SRCDIR}/public/iservernetworkable.h"
			"${SRCDIR}/public/ISpatialPartition.h"
			"${SRCDIR}/public/ivoiceserver.h"
			"${SRCDIR}/public/KeyValues.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/MATHLIB.H"
			"${SRCDIR}/public/measure_section.h"
			"${SRCDIR}/public/MemPool.h"
			"${SRCDIR}/public/mem_fgets.h"
			"${SRCDIR}/public/model_types.h"
			"${SRCDIR}/public/NetworkStringTableDefs.h"
			"${SRCDIR}/public/networkvar.h"
			"${SRCDIR}/public/plane.h"
			"${SRCDIR}/public/PlayerState.h"
			"${SRCDIR}/public/processor_detect.h"
			"${SRCDIR}/public/protected_things.h"
			"${SRCDIR}/public/rope_physics.h"
			"${SRCDIR}/public/rope_shared.h"
			"${SRCDIR}/public/saverestoretypes.h"
			"${SRCDIR}/public/server_class.h"
			"${SRCDIR}/public/shake.h"
			"${SRCDIR}/public/shattersurfacetypes.h"
			"${SRCDIR}/public/simple_physics.h"
			"${SRCDIR}/public/soundflags.h"
			"${SRCDIR}/public/StringPool.h"
			"${SRCDIR}/public/StringRegistry.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/studio.h"
			"${SRCDIR}/public/terrainmod.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/tier0/mem.h"
			"${SRCDIR}/public/tier0/memalloc.h"
			"${SRCDIR}/public/tier0/memdbgoff.h"
			"${SRCDIR}/public/tier0/memdbgon.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/tier0/vprof.h"
			"${SRCDIR}/public/usercmd.h"
			"${SRCDIR}/public/UtlBuffer.h"
			"${SRCDIR}/public/utldict.h"
			"${SRCDIR}/public/utllinkedlist.h"
			"${SRCDIR}/public/utlmap.h"
			"${SRCDIR}/public/UtlMemory.h"
			"${SRCDIR}/public/utlpriorityqueue.h"
			"${SRCDIR}/public/utlrbtree.h"
			"${SRCDIR}/public/utlsymbol.h"
			"${SRCDIR}/public/UtlVector.h"
			"${SRCDIR}/public/vallocator.h"
			"${SRCDIR}/public/vcollide.h"
			"${SRCDIR}/public/vcollide_parse.h"
			"${SRCDIR}/public/vector.h"
			"${SRCDIR}/public/vector2d.h"
			"${SRCDIR}/public/vector4d.h"
			"${SRCDIR}/public/vmatrix.h"
			"${SRCDIR}/public/vphysics/constraints.h"
			"${SRCDIR}/public/vphysics/vehicles.h"
			"${SRCDIR}/public/vphysics_interface.h"
			"${SRCDIR}/public/vplane.h"
			"${SRCDIR}/public/vstdlib/IKeyValuesSystem.h"
			"${SRCDIR}/public/vstdlib/random.h"
			"${SRCDIR}/public/vstdlib/strtools.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/worldsize.h"

			"actanimating.h"
			"AI_BaseActor.h"
			"AI_BaseHumanoid.h"
			"AI_BaseHumanoid_Movement.h"
			"AI_BaseNPC.h"
			"AI_BaseNPC_Flyer.h"
			"AI_BaseNPC_Flyer_New.h"
			"ai_basenpc_physicsflyer.h"
			"AI_Behavior.h"
			"ai_behavior_assault.h"
			"AI_Behavior_Follow.h"
			"AI_Behavior_Lead.h"
			"AI_Behavior_Standoff.h"
			"AI_Component.h"
			"AI_Condition.h"
			"AI_Criteria.h"
			"AI_Debug.h"
			"AI_Default.h"
			"AI_DynamicLink.h"
			"AI_GoalEntity.h"
			"AI_Hint.h"
			"AI_Hull.h"
			"AI_InitUtils.h"
			"AI_Interest_Target.h"
			"AI_Link.h"
			"AI_LocalNavigator.h"
			"AI_Memory.h"
			"AI_Motor.h"
			"AI_MoveProbe.h"
			"AI_MoveShoot.h"
			"AI_MoveSolver.h"
			"AI_MoveTypes.h"
			"AI_Namespaces.h"
			"AI_NavGoalType.h"
			"AI_Navigator.h"
			"AI_NavType.h"
			"AI_Nav_Property.h"
			"AI_Network.h"
			"AI_NetworkManager.h"
			"AI_Node.h"
			"AI_NPCState.h"
			"AI_Pathfinder.h"
			"AI_PlaneSolver.h"
			"AI_ResponseSystem.h"
			"AI_Route.h"
			"AI_RouteDist.h"
			"AI_SaveRestore.h"
			"AI_Schedule.h"
			"AI_ScriptConditions.h"
			"AI_Senses.h"
			"AI_Speech.h"
			"AI_Squad.h" # !TF2
			"AI_SquadSlot.h"
			"AI_TacticalServices.h"
			"AI_Task.h"
			"ai_trackpather.h"
			"ai_utils.h"
			"AI_Waypoint.h"
			"BaseAnimating.h"
			"BaseAnimatingOverlay.h"
			"BaseCombatCharacter.h"
			"basecombatweapon.h"
			"BaseEntity.h"
			"BaseFlex.h"
			"basenetworkable.h"
			"BasePropDoor.h"
			"basetempentity.h"
			"BaseToggle.h"
			"BaseViewModel.h"
			"base_transmit_proxy.h"
			"BitString.h"
			"buttons.h"
			"cbase.h"
			"client.h"
			"cplane.h"
			"CRagdollMagnet.h" # !CSTRIKE && !HL1
			"damagemodifier.h"
			"doors.h"
			"enginecallback.h"
			"entityapi.h"
			"EntityFlame.h" # !CSTRIKE && !HL1
			"EntityInput.h"
			"EntityList.h"
			"entitymapdata.h"
			"EntityOutput.h"
			"EnvLaser.h"
			"EnvMessage.h"
			"envmicrophone.h"
			"EventLog.h"
			"EventQueue.h"
			"event_tempentity_tester.h"
			"explode.h"
			"filters.h"
			"fire.h"
			"fire_smoke.h"
			"fogcontroller.h"
			"fourwheelvehiclephysics.h"
			"func_areaportalbase.h"
			"func_areaportalwindow.h"
			"func_break.h"
			"func_breakablesurf.h"
			"func_movelinear.h"
			"game.h"
			"GameInterface.h"
			"Gib.h"
			"globals.h"
			"globalstate.h"
			"globalstate_private.h"
			"GrenadeThrown.h" # !CSTRIKE
			"hierarchy.h"
			#"hl1_dll/hl1_weapon_handgrenade.h"
			"h_cycler.h" # !CSTRIKE && !HL1
			"ilagcompensationmanager.h"
			"init_factory.h"
			"iservervehicle.h"
			"items.h"
			"lights.h"
			"LockSounds.h"
			"logicrelay.h"
			"mapentities.h"
			"maprules.h"
			"modelentities.h"
			"monstermaker.h" # !CSTRIKE && !HL2 && !HL1
			"movehelper_server.h"
			"movie_explosion.h"
			"NDebugOverlay.h"
			"netstatemgr.h"
			"networkstringtable_gamedll.h"
			"npc_Talker.h"
			"particle_fire.h"
			"particle_light.h"
			"particle_smokegrenade.h"
			"physics.h"
			"physics_bone_follower.h" # !CSTRIKE && !HL1
			"physics_cannister.h"
			"physics_fx.h"
			"physics_impact_damage.h"
			"physics_prop_ragdoll.h"
			"physobj.h"
			"phys_controller.h"
			"player.h"
			"playerlocaldata.h"
			"player_command.h"
			"player_resource.h"
			"point_template.h"
			"props.h"
			"recipientfilter.h"
			"rope.h"
			"sceneentity.h"
			"scripted.h"
			"ScriptedTarget.h"
			"sendproxy.h"
			"simtimer.h"
			"SkyCamera.h"
			"soundent.h"
			"soundscape.h"
			"splash.h"
			"team.h"
			"team_spawnpoint.h"
			"TemplateEntities.h"
			"terrainmodmgr.h"
			"test_stressentities.h"
			"textstatsmgr.h"
			"te_effect_dispatch.h"
			"trains.h"
			"triggers.h"
			"util.h"
			"variant_t.h"
			"vehicle_base.h" # !CSTRIKE && !TF2 && !HL1
			"vehicle_sounds.h"
			"vguiscreen.h"
			"WCEdit.h"
			"winlite.h"
			"world.h"
		#}
	)
END_SRC( SERVER_BASE_HEADER_FILES "Header Files" )

function( target_use_server_base target EXCLUDE_SOURCES )

	set( USED_SOURCES ${SERVER_BASE_SOURCE_FILES} ${SERVER_BASE_HEADER_FILES} )

	if( ${EXCLUDE_SOURCES} )
		list( REMOVE_ITEM USED_SOURCES ${${EXCLUDE_SOURCES}} )
	endif()

	set_property( TARGET ${target} PROPERTY FOLDER "Game" )

	set_target_properties(
		${target} PROPERTIES

		LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/dlls/${target}"
		RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/dlls/${target}"
		ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/dlls/${target}"
	)

	target_sources( ${target} PRIVATE ${USED_SOURCES} )

	target_include_directories(
		${target} PRIVATE

		"${SRCDIR}/game_shared"
		"${SRCDIR}/utils/common"
		"${SRCDIR}/dlls"
	)

	target_compile_definitions(
		${target} PRIVATE

		"$<$<CONFIG:Debug>:fopen=dont_use_fopen>"
		GAME_DLL
		sprintf=use_Q_snprintf_instead_of_sprintf
		VECTOR
		strncpy=use_Q_strncpy_instead
		_snprintf=use_Q_snprintf_instead
		PROTECTED_THINGS_ENABLE
	)

	target_precompile_headers(
		${target} PRIVATE
		"cbase.h"
	)

endfunction()
