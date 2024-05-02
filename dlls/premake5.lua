local prj = project("server_cstrike")
	prj.build_folders = {"cstrike/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "server"
	local tdir = "%{cfg.buildcfg}_cstrike"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("game_shared/cstrike"),
		src("public"),
		src("game_shared"),
		src("utils/common"),
		src("dlls"),
		src("dlls/cstrike"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x22200000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_dll/env_speaker.cpp",
		"cstrike/cs_bot_temp.cpp",
		"cstrike/cs_client.cpp",
		"cstrike/cs_eventlog.cpp",
		"cstrike/cs_hostage.cpp",
		"cstrike/cs_player.cpp",
		"cstrike/cs_playermove.cpp",
		"cstrike/cs_team.cpp",
		"cstrike/func_bomb_target.cpp",
		"cstrike/func_buy_zone.cpp",
		"cstrike/item_assaultsuit.cpp",
		"cstrike/item_kevlar.cpp",
		"cstrike/mapinfo.cpp",
		"cterrainmorph.cpp",

		src("game_shared/cstrike/cs_gamemovement.cpp"),
		src("game_shared/cstrike/cs_gamerules.cpp"),
		src("game_shared/cstrike/cs_player_shared.cpp"),
		src("game_shared/cstrike/cs_playeranimstate.cpp"),
		src("game_shared/cstrike/cs_shareddefs.cpp"),
		src("game_shared/cstrike/cs_usermessages.cpp"),
		src("game_shared/cstrike/cs_weapon_parse.cpp"),
		src("game_shared/cstrike/flashbang_projectile.cpp"),
		src("game_shared/cstrike/hegrenade_projectile.cpp"),
		src("game_shared/cstrike/weapon_ak47.cpp"),
		src("game_shared/cstrike/weapon_aug.cpp"),
		src("game_shared/cstrike/weapon_awp.cpp"),
		src("game_shared/cstrike/weapon_basecsgrenade.cpp"),
		src("game_shared/cstrike/weapon_c4.cpp"),
		src("game_shared/cstrike/weapon_csbase.cpp"),
		src("game_shared/cstrike/weapon_csbasegun.cpp"),
		src("game_shared/cstrike/weapon_deagle.cpp"),
		src("game_shared/cstrike/weapon_famas.cpp"),
		src("game_shared/cstrike/weapon_fiveseven.cpp"),
		src("game_shared/cstrike/weapon_flashbang.cpp"),
		src("game_shared/cstrike/weapon_g3sg1.cpp"),
		src("game_shared/cstrike/weapon_galil.cpp"),
		src("game_shared/cstrike/weapon_glock.cpp"),
		src("game_shared/cstrike/weapon_hegrenade.cpp"),
		src("game_shared/cstrike/weapon_knife.cpp"),
		src("game_shared/cstrike/weapon_m249.cpp"),
		src("game_shared/cstrike/weapon_m3.cpp"),
		src("game_shared/cstrike/weapon_m4a1.cpp"),
		src("game_shared/cstrike/weapon_mac10.cpp"),
		src("game_shared/cstrike/weapon_mp5navy.cpp"),
		src("game_shared/cstrike/weapon_p228.cpp"),
		src("game_shared/cstrike/weapon_p90.cpp"),
		src("game_shared/cstrike/weapon_scout.cpp"),
		src("game_shared/cstrike/weapon_sg550.cpp"),
		src("game_shared/cstrike/weapon_sg552.cpp"),
		src("game_shared/cstrike/weapon_ump45.cpp"),
		src("game_shared/cstrike/weapon_usp.cpp"),

		"hl2_dll/assassin_smoke.h",
		"cstrike/cs_client.h",
		"cstrike/cs_hostage.h",
		"cstrike/cs_player.h",
		"cstrike/cs_team.h",
		"cstrike/mapinfo.h",
		"ai_squad.h",

		src("game_shared/cstrike/cs_gamerules.h"),
		src("game_shared/cstrike/cs_playeranimstate.h"),
		src("game_shared/cstrike/cs_shareddefs.h"),
		src("game_shared/cstrike/cs_weapon_parse.h"),
		src("game_shared/cstrike/flashbang_projectile.h"),
		src("game_shared/cstrike/hegrenade_projectile.h"),
		src("game_shared/cstrike/weapon_basecsgrenade.h"),
		src("game_shared/cstrike/weapon_c4.h"),
		src("game_shared/cstrike/weapon_csbase.h"),
		src("game_shared/cstrike/weapon_csbasegun.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "_DEBUG", "fopen=dont_use_fopen", "CSTRIKE_DLL", "USES_SAVERESTORE", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "CSTRIKE_DLL", "USES_SAVERESTORE", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Dynamic libs
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Dynamic libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



local prj = project("server_hl1")
	prj.build_folders = {"hl1/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "server"
	local tdir = "%{cfg.buildcfg}_hl1"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("game_shared/hl1"),
		src("game_shared/hl2"),
		src("public"),
		src("game_shared"),
		src("utils/common"),
		src("dlls"),
		src("dlls/hl1_dll"),
		src("dlls/hl2_dll"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x22200000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_dll/antlion_dust.cpp",
		"hl2_dll/assassin_smoke.cpp",
		"hl2_dll/rotorwash.cpp",
		"hl2_dll/ai_allymanager.cpp",
		"hl2_dll/cbasespriteprojectile.cpp",
		"hl2_dll/energy_wave.cpp",
		"hl2_dll/func_monitor.cpp",
		"hl2_dll/grenade_beam.cpp",
		"hl2_dll/grenade_homer.cpp",
		"hl2_dll/hl_playermove.cpp",
		"hl2_dll/look_door.cpp",
		"hl2_dll/monster_dummy.cpp",
		"hl2_dll/player_control.cpp",
		"hl2_dll/point_camera.cpp",
		"hl2_dll/waterlodcontrol.cpp",
		"hl1_dll/hl1_ai_basenpc.cpp",
		"hl1_dll/hl1_basecombatweapon.cpp",
		"hl1_dll/hl1_basegrenade.cpp",
		"hl1_dll/hl1_client.cpp",
		"hl1_dll/hl1_ents.cpp",
		"hl1_dll/hl1_env_speaker.cpp",
		"hl1_dll/hl1_eventlog.cpp",
		"hl1_dll/hl1_func_recharge.cpp",
		"hl1_dll/hl1_func_tank.cpp",
		"hl1_dll/hl1_grenade_mp5.cpp",
		"hl1_dll/hl1_grenade_spit.cpp",
		"hl1_dll/hl1_item_ammo.cpp",
		"hl1_dll/hl1_item_battery.cpp",
		"hl1_dll/hl1_item_healthkit.cpp",
		"hl1_dll/hl1_item_longjump.cpp",
		"hl1_dll/hl1_item_suit.cpp",
		"hl1_dll/hl1_items.cpp",
		"hl1_dll/hl1_monstermaker.cpp",
		"hl1_dll/hl1_npc_aflock.cpp",
		"hl1_dll/hl1_npc_agrunt.cpp",
		"hl1_dll/hl1_npc_apache.cpp",
		"hl1_dll/hl1_npc_barnacle.cpp",
		"hl1_dll/hl1_npc_barney.cpp",
		"hl1_dll/hl1_npc_bigmomma.cpp",
		"hl1_dll/hl1_npc_bloater.cpp",
		"hl1_dll/hl1_npc_bullsquid.cpp",
		"hl1_dll/hl1_npc_controller.cpp",
		"hl1_dll/hl1_npc_gargantua.cpp",
		"hl1_dll/hl1_npc_gman.cpp",
		"hl1_dll/hl1_npc_hassassin.cpp",
		"hl1_dll/hl1_npc_headcrab.cpp",
		"hl1_dll/hl1_npc_hgrunt.cpp",
		"hl1_dll/hl1_npc_hornet.cpp",
		"hl1_dll/hl1_npc_houndeye.cpp",
		"hl1_dll/hl1_npc_ichthyosaur.cpp",
		"hl1_dll/hl1_npc_leech.cpp",
		"hl1_dll/hl1_npc_nihilanth.cpp",
		"hl1_dll/hl1_npc_osprey.cpp",
		"hl1_dll/hl1_npc_roach.cpp",
		"hl1_dll/hl1_npc_scientist.cpp",
		"hl1_dll/hl1_npc_snark.cpp",
		"hl1_dll/hl1_npc_talker.cpp",
		"hl1_dll/hl1_npc_tentacle.cpp",
		"hl1_dll/hl1_npc_turret.cpp",
		"hl1_dll/hl1_npc_vortigaunt.cpp",
		"hl1_dll/hl1_npc_zombie.cpp",
		"hl1_dll/hl1_player.cpp",
		"hl1_dll/hl1_te_beamfollow.cpp",
		"hl1_dll/hl1_te_boltstick.cpp",
		"hl1_dll/hl1_weapon_357.cpp",
		"hl1_dll/hl1_weapon_crossbow.cpp",
		"hl1_dll/hl1_weapon_crowbar.cpp",
		"hl1_dll/hl1_weapon_egon.cpp",
		"hl1_dll/hl1_weapon_gauss.cpp",
		"hl1_dll/hl1_weapon_glock.cpp",
		"hl1_dll/hl1_weapon_handgrenade.cpp",
		"hl1_dll/hl1_weapon_hornetgun.cpp",
		"hl1_dll/hl1_weapon_mp5.cpp",
		"hl1_dll/hl1_weapon_rpg.cpp",
		"hl1_dll/hl1_weapon_satchel.cpp",
		"hl1_dll/hl1_weapon_shotgun.cpp",
		"hl1_dll/hl1_weapon_snark.cpp",
		"hl1_dll/hl1_weapon_tripmine.cpp",
		"hl1_dll/hl1_weaponbox.cpp",
		"smoke_trail.cpp",
		"basegrenade_concussion.cpp",
		"basegrenade_contact.cpp",
		"cterrainmorph.cpp",
		"grenadethrown.cpp",
		"h_cycler.cpp",
		"physgun.cpp",

		src("game_shared/hl1/hl1_basecombatweapon_shared.cpp"),
		src("game_shared/hl1/hl1_gamemovement.cpp"),
		src("game_shared/hl1/hl1_gamerules.cpp"),
		src("game_shared/hl1/hl1_usermessages.cpp"),
		src("game_shared/basegrenade_shared.cpp"),
		src("game_shared/weapon_parse_default.cpp"),

		"hl2_dll/assassin_smoke.h",
		"hl2_dll/ai_interactions.h",
		"hl2_dll/cbasehelicopter.h",
		"hl2_dll/cbasespriteprojectile.h",
		"hl2_dll/energy_wave.h",
		"hl2_dll/grenade_beam.h",
		"hl2_dll/player_control.h",
		"hl2_dll/rotorwash.h",
		"hl1_dll/hl1_ai_basenpc.h",
		"hl1_dll/hl1_basegrenade.h",
		"hl1_dll/hl1_ents.h",
		"hl1_dll/hl1_grenade_mp5.h",
		"hl1_dll/hl1_grenade_spit.h",
		"hl1_dll/hl1_items.h",
		"hl1_dll/hl1_monstermaker.h",
		"hl1_dll/hl1_npc_barnacle.h",
		"hl1_dll/hl1_npc_barney.h",
		"hl1_dll/hl1_npc_bullsquid.h",
		"hl1_dll/hl1_npc_gargantua.h",
		"hl1_dll/hl1_npc_headcrab.h",
		"hl1_dll/hl1_npc_hgrunt.h",
		"hl1_dll/hl1_npc_hornet.h",
		"hl1_dll/hl1_npc_houndeye.h",
		"hl1_dll/hl1_npc_ichthyosaur.h",
		"hl1_dll/hl1_npc_scientist.h",
		"hl1_dll/hl1_npc_snark.h",
		"hl1_dll/hl1_npc_talker.h",
		"hl1_dll/hl1_npc_vortigaunt.h",
		"hl1_dll/hl1_npc_zombie.h",
		"hl1_dll/hl1_player.h",
		"hl1_dll/hl1_weapon_mp5.h",
		"hl1_dll/hl1_weapon_rpg.h",
		"hl1_dll/hl1_weapon_satchel.h",
		"hl1_cbasehelicopter.h",
		"ai_squad.h",
		"grenadethrown.h",

		src("game_shared/hl1/hl1_basecombatweapon_shared.h"),
		src("game_shared/hl1/hl1_gamemovement.h"),
		src("game_shared/hl1/hl1_gamerules.h"),
		src("game_shared/hl1/hl1_player_shared.h"),
		src("game_shared/hl2_shareddefs.h"),
		src("game_shared/hl_movedata.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "_DEBUG", "HL1_DLL", "USES_SAVERESTORE", "fopen=dont_use_fopen", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "HL1_DLL", "USES_SAVERESTORE", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Dynamic libs
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Dynamic libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



local prj = project("server_hl2")
	prj.build_folders = {"hl2/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "server"
	local tdir = "%{cfg.buildcfg}_hl2"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("game_shared/hl2"),
		src("public"),
		src("game_shared"),
		src("utils/common"),
		src("dlls"),
		src("dlls/hl2_dll"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x22200000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_dll/antlion_dust.cpp",
		"hl2_dll/assassin_smoke.cpp",
		"hl2_dll/rotorwash.cpp",
		"hl2_dll/ai_allymanager.cpp",
		"hl2_dll/ar2_explosion.cpp",
		"hl2_dll/basehlcombatweapon.cpp",
		"hl2_dll/cbasehelicopter.cpp",
		"hl2_dll/cbasespriteprojectile.cpp",
		"hl2_dll/energy_wave.cpp",
		"hl2_dll/env_speaker.cpp",
		"hl2_dll/extinguisherjet.cpp",
		"hl2_dll/func_monitor.cpp",
		"hl2_dll/func_recharge.cpp",
		"hl2_dll/func_tank.cpp",
		"hl2_dll/grenade_ar2.cpp",
		"hl2_dll/grenade_beam.cpp",
		"hl2_dll/grenade_brickbat.cpp",
		"hl2_dll/grenade_bugbait.cpp",
		"hl2_dll/grenade_energy.cpp",
		"hl2_dll/grenade_frag.cpp",
		"hl2_dll/grenade_homer.cpp",
		"hl2_dll/grenade_hopwire.cpp",
		"hl2_dll/grenade_molotov.cpp",
		"hl2_dll/grenade_pathfollower.cpp",
		"hl2_dll/grenade_satchel.cpp",
		"hl2_dll/grenade_scanner.cpp",
		"hl2_dll/grenade_spit.cpp",
		"hl2_dll/grenade_tripmine.cpp",
		"hl2_dll/grenade_tripwire.cpp",
		"hl2_dll/hl2_client.cpp",
		"hl2_dll/hl2_eventlog.cpp",
		"hl2_dll/hl2_player.cpp",
		"hl2_dll/hl2_playerlocaldata.cpp",
		"hl2_dll/hl_playermove.cpp",
		"hl2_dll/item_ammo.cpp",
		"hl2_dll/item_battery.cpp",
		"hl2_dll/item_healthkit.cpp",
		"hl2_dll/item_suit.cpp",
		"hl2_dll/look_door.cpp",
		"hl2_dll/monster_dummy.cpp",
		"hl2_dll/npc_alyx.cpp",
		"hl2_dll/npc_antlion.cpp",
		"hl2_dll/npc_antliongrub.cpp",
		"hl2_dll/npc_antlionguard.cpp",
		"hl2_dll/npc_assassin.cpp",
		"hl2_dll/npc_attackchopper.cpp",
		"hl2_dll/npc_barnacle.cpp",
		"hl2_dll/npc_barney.cpp",
		"hl2_dll/npc_basezombie.cpp",
		"hl2_dll/npc_breen.cpp",
		"hl2_dll/npc_bullseye.cpp",
		"hl2_dll/npc_bullsquid.cpp",
		"hl2_dll/npc_citizen17.cpp",
		"hl2_dll/npc_combine.cpp",
		"hl2_dll/npc_combinecamera.cpp",
		"hl2_dll/npc_combinedropship.cpp",
		"hl2_dll/npc_combinee.cpp",
		"hl2_dll/npc_combineguard.cpp",
		"hl2_dll/npc_combinegunship.cpp",
		"hl2_dll/npc_combines.cpp",
		"hl2_dll/npc_conscript.cpp",
		"hl2_dll/npc_crabsynth.cpp",
		"hl2_dll/npc_cranedriver.cpp",
		"hl2_dll/npc_crow.cpp",
		"hl2_dll/npc_eli.cpp",
		"hl2_dll/npc_enemyfinder.cpp",
		"hl2_dll/npc_fastzombie.cpp",
		"hl2_dll/npc_headcrab.cpp",
		"hl2_dll/npc_houndeye.cpp",
		"hl2_dll/npc_hydra.cpp",
		"hl2_dll/npc_ichthyosaur.cpp",
		"hl2_dll/npc_kleiner.cpp",
		"hl2_dll/npc_launcher.cpp",
		"hl2_dll/npc_launcher.cpp",
		"hl2_dll/npc_lightstalk.cpp",
		"hl2_dll/npc_manhack.cpp",
		"hl2_dll/npc_metropolice.cpp",
		"hl2_dll/npc_missiledefense.cpp",
		"hl2_dll/npc_monk.cpp",
		"hl2_dll/npc_mortarsynth.cpp",
		"hl2_dll/npc_mossman.cpp",
		"hl2_dll/npc_odell.cpp",
		"hl2_dll/npc_poisonzombie.cpp",
		"hl2_dll/npc_roller.cpp",
		"hl2_dll/npc_rollerbuddy.cpp",
		"hl2_dll/npc_rollerbull.cpp",
		"hl2_dll/npc_rollerdozer.cpp",
		"hl2_dll/npc_rollermine.cpp",
		"hl2_dll/npc_rollerturret.cpp",
		"hl2_dll/npc_scanner.cpp",
		"hl2_dll/npc_spotlight.cpp",
		"hl2_dll/npc_sscanner.cpp",
		"hl2_dll/npc_sscanner_beam.cpp",
		"hl2_dll/npc_stalker.cpp",
		"hl2_dll/npc_strider.cpp",
		"hl2_dll/npc_turret_ceiling.cpp",
		"hl2_dll/npc_turret_floor.cpp",
		"hl2_dll/npc_vehicledriver.cpp",
		"hl2_dll/npc_vortigaunt.cpp",
		"hl2_dll/npc_wscanner.cpp",
		"hl2_dll/npc_zombie.cpp",
		"hl2_dll/player_control.cpp",
		"hl2_dll/player_manhack.cpp",
		"hl2_dll/player_missile.cpp",
		"hl2_dll/point_apc_controller.cpp",
		"hl2_dll/point_camera.cpp",
		"hl2_dll/proto_sniper.cpp",
		"hl2_dll/scanner_shield.cpp",
		"hl2_dll/vehicle_airboat.cpp",
		"hl2_dll/vehicle_apc.cpp",
		"hl2_dll/vehicle_base.cpp",
		"hl2_dll/vehicle_baseserver.cpp",
		"hl2_dll/vehicle_chopper.cpp",
		"hl2_dll/vehicle_crane.cpp",
		"hl2_dll/vehicle_jeep.cpp",
		"hl2_dll/waterlodcontrol.cpp",
		"hl2_dll/weapon_ar1.cpp",
		"hl2_dll/weapon_ar2.cpp",
		"hl2_dll/weapon_binoculars.cpp",
		"hl2_dll/weapon_brickbat.cpp",
		"hl2_dll/weapon_bugbait.cpp",
		"hl2_dll/weapon_cguard.cpp",
		"hl2_dll/weapon_crowbar.cpp",
		"hl2_dll/weapon_extinguisher.cpp",
		"hl2_dll/weapon_flaregun.cpp",
		"hl2_dll/weapon_frag.cpp",
		"hl2_dll/weapon_gauss.cpp",
		"hl2_dll/weapon_hgm1.cpp",
		"hl2_dll/weapon_hopwire.cpp",
		"hl2_dll/weapon_iceaxe.cpp",
		"hl2_dll/weapon_immolator.cpp",
		"hl2_dll/weapon_irifle.cpp",
		"hl2_dll/weapon_manhack.cpp",
		"hl2_dll/weapon_molotov.cpp",
		"hl2_dll/weapon_physcannon.cpp",
		"hl2_dll/weapon_pistol.cpp",
		"hl2_dll/weapon_rollerwand.cpp",
		"hl2_dll/weapon_rpg.cpp",
		"hl2_dll/weapon_shotgun.cpp",
		"hl2_dll/weapon_slam.cpp",
		"hl2_dll/weapon_smg1.cpp",
		"hl2_dll/weapon_smg2.cpp",
		"hl2_dll/weapon_sniperrifle.cpp",
		"hl2_dll/weapon_stickylauncher.cpp",
		"hl2_dll/weapon_stunstick.cpp",
		"hl2_dll/weapon_thumper.cpp",
		"hl2_dll/weapon_tripwire.cpp",
		"hl2_dll/weapon_tripwire.cpp",
		"smoke_trail.cpp",
		"basebludgeonweapon.cpp",
		"npc_leader.cpp",
		"weapon_cubemap.cpp",
		"basegrenade_concussion.cpp",
		"basegrenade_contact.cpp",
		"cterrainmorph.cpp",
		"grenadethrown.cpp",
		"h_cycler.cpp",
		"monstermaker.cpp",
		"physgun.cpp",

		src("game_shared/hl2/basehlcombatweapon_shared.cpp"),
		src("game_shared/hl2/hl2_gamerules.cpp"),
		src("game_shared/hl2/hl2_usermessages.cpp"),
		src("game_shared/hl_gamemovement.cpp"),
		src("game_shared/basegrenade_shared.cpp"),
		src("game_shared/weapon_parse_default.cpp"),

		"hl2_dll/assassin_smoke.h",
		"hl2_dll/ai_interactions.h",
		"hl2_dll/ar2_explosion.h",
		"hl2_dll/cbasehelicopter.h",
		"hl2_dll/cbasespriteprojectile.h",
		"hl2_dll/energy_wave.h",
		"hl2_dll/extinguisherjet.h",
		"hl2_dll/grenade_ar2.h",
		"hl2_dll/grenade_beam.h",
		"hl2_dll/grenade_brickbat.h",
		"hl2_dll/grenade_bugbait.h",
		"hl2_dll/grenade_energy.h",
		"hl2_dll/grenade_frag.h",
		"hl2_dll/grenade_homer.h",
		"hl2_dll/grenade_molotov.h",
		"hl2_dll/grenade_pathfollower.h",
		"hl2_dll/grenade_satchel.h",
		"hl2_dll/grenade_scanner.h",
		"hl2_dll/grenade_spit.h",
		"hl2_dll/grenade_tripmine.h",
		"hl2_dll/grenade_tripwire.h",
		"hl2_dll/hl2_player.h",
		"hl2_dll/hl2_playerlocaldata.h",
		"hl2_dll/npc_alyx.h",
		"hl2_dll/npc_antliongrub.h",
		"hl2_dll/npc_assassin.h",
		"hl2_dll/npc_barnacle.h",
		"hl2_dll/npc_basezombie.h",
		"hl2_dll/npc_bullseye.h",
		"hl2_dll/npc_bullsquid.h",
		"hl2_dll/npc_citizen17.h",
		"hl2_dll/npc_combine.h",
		"hl2_dll/npc_combinee.h",
		"hl2_dll/npc_combines.h",
		"hl2_dll/npc_conscript.h",
		"hl2_dll/npc_headcrab.h",
		"hl2_dll/npc_houndeye.h",
		"hl2_dll/npc_hydra.h",
		"hl2_dll/npc_lightstalk.h",
		"hl2_dll/npc_manhack.h",
		"hl2_dll/npc_metropolice.h",
		"hl2_dll/npc_mortarsynth.h",
		"hl2_dll/npc_odell.h",
		"hl2_dll/npc_roller.h",
		"hl2_dll/npc_rollerbuddy.h",
		"hl2_dll/npc_sscanner.h",
		"hl2_dll/npc_sscanner_beam.h",
		"hl2_dll/npc_stalker.h",
		"hl2_dll/npc_vortigaunt.h",
		"hl2_dll/npc_wscanner.h",
		"hl2_dll/player_control.h",
		"hl2_dll/rotorwash.h",
		"hl2_dll/scanner_shield.h",
		"hl2_dll/weapon_ar2.h",
		"hl2_dll/weapon_brickbat.h",
		"hl2_dll/weapon_flaregun.h",
		"hl2_dll/weapon_gauss.h",
		"hl2_dll/weapon_immolator.h",
		"hl2_dll/weapon_molotov.h",
		"hl2_dll/weapon_rpg.h",
		"hl2_dll/weapon_slam.h",
		"hl2_dll/weapon_tripwire.h",
		"hl2_dll/basehlcombatweapon.h",
		"tf2_dll/tf_func_construction_yard.h",
		"tf2_dll/tf_func_mass_teleport.h",
		"tf2_dll/tf_obj_armor_upgrade.h",
		"tf2_dll/tf_obj_barbed_wire.h",
		"tf2_dll/tf_obj_buff_station.h",
		"tf2_dll/tf_obj_bunker.h",
		"tf2_dll/tf_obj_manned_missilelauncher.h",
		"tf2_dll/tf_obj_sandbag_bunker.h",
		"tf2_dll/tf_vehicle_tank.h",
		"tf2_dll/tf_vehicle_teleport_station.h",
		"basebludgeonweapon.h",
		"npc_leader.h",
		"vehicle_base.h",
		"cragdollmagnet.h",
		"entityflame.h",
		"h_cycler.h",
		"ai_squad.h",
		"grenadethrown.h",
		"physics_bone_follower.h",

		src("game_shared/tf2/baseobject_shared.h"),
		src("game_shared/tf2/basetfvehicle.h"),
		src("game_shared/tf2/env_laserdesignation.h"),
		src("game_shared/tf2/ihasbuildpoints.h"),
		src("game_shared/tf2/tf_obj_base_manned_gun.h"),
		src("game_shared/tf2/tf_obj_manned_plasmagun_shared.h"),
		src("game_shared/hl2/hl2_gamerules.h"),
		src("game_shared/hl2/basehlcombatweapon_shared.h"),
		src("game_shared/hl2_shareddefs.h"),
		src("game_shared/hl_movedata.h"),
		src("game_shared/hl2_player_shared.h"),
		src("game_shared/ragdoll_shared.h"),
		src("game_shared/solidsetdefaults.h"),
		src("game_shared/touchlink.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "_DEBUG", "HL2_DLL", "USES_SAVERESTORE", "fopen=dont_use_fopen", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "HL2_DLL", "USES_SAVERESTORE", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Dynamic libs
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Dynamic libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



local prj = project("server_tf2")
	prj.build_folders = {"tf2/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "server"
	local tdir = "%{cfg.buildcfg}_tf2"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		".",
		src("ivp/IVP_Physics"),
		src("ivp/IVP_Collision"),
		src("ivp/IVP_Controller"),
		src("ivp/IVP_Utility"),
		src("ivp/IVP_Surface_manager"),
		src("ivp"), -- FIXME
		src("ivp/IVP_Compact_Builder"),
		src("statemachine"), -- FIXME
		src("game_shared/tf2"),
		src("public"),
		src("game_shared"),
		src("utils/common"),
		src("dlls"),
		src("dlls/tf2_dll"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x22200000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_dll/ai_allymanager.cpp",
		"hl2_dll/env_speaker.cpp",
		"tf2_dll/tf_class_commando.cpp",
		"tf2_dll/tf_class_defender.cpp",
		"tf2_dll/tf_class_escort.cpp",
		"tf2_dll/tf_class_infiltrator.cpp",
		"tf2_dll/tf_class_medic.cpp",
		"tf2_dll/tf_class_pyro.cpp",
		"tf2_dll/tf_class_recon.cpp",
		"tf2_dll/tf_class_sapper.cpp",
		"tf2_dll/tf_class_sniper.cpp",
		"tf2_dll/tf_class_support.cpp",
		"tf2_dll/tf_class_support.cpp",
		"tf2_dll/tf_playermove.cpp",
		"tf2_dll/basecombatcharacter_tf2.cpp",
		"tf2_dll/bot_base.cpp",
		"tf2_dll/controlzone.cpp",
		"tf2_dll/demo_entities.cpp",
		"tf2_dll/entity_burn_effect.cpp",
		"tf2_dll/env_fallingrocks.cpp",
		"tf2_dll/env_meteor.cpp",
		"tf2_dll/fire_damage_mgr.cpp",
		"tf2_dll/gasoline_blob.cpp",
		"tf2_dll/info_act.cpp",
		"tf2_dll/info_add_resources.cpp",
		"tf2_dll/info_buildpoint.cpp",
		"tf2_dll/info_customtech.cpp",
		"tf2_dll/info_input_playsound.cpp",
		"tf2_dll/info_input_resetbanks.cpp",
		"tf2_dll/info_input_resetobjects.cpp",
		"tf2_dll/info_input_respawnplayers.cpp",
		"tf2_dll/info_minimappulse.cpp",
		"tf2_dll/info_output_team.cpp",
		"tf2_dll/info_vehicle_bay.cpp",
		"tf2_dll/mapdata_server.cpp",
		"tf2_dll/menu_base.cpp",
		"tf2_dll/mortar_round.cpp",
		"tf2_dll/npc_bug_builder.cpp",
		"tf2_dll/npc_bug_hole.cpp",
		"tf2_dll/npc_bug_warrior.cpp",
		"tf2_dll/order_assist.cpp",
		"tf2_dll/order_buildsentrygun.cpp",
		"tf2_dll/order_buildshieldwall.cpp",
		"tf2_dll/order_events.cpp",
		"tf2_dll/order_heal.cpp",
		"tf2_dll/order_helpers.cpp",
		"tf2_dll/order_killmortarguy.cpp",
		"tf2_dll/order_mortar_attack.cpp",
		"tf2_dll/order_player.cpp",
		"tf2_dll/order_repair.cpp",
		"tf2_dll/order_resourcepump.cpp",
		"tf2_dll/order_resupply.cpp",
		"tf2_dll/orders.cpp",
		"tf2_dll/ragdoll_shadow.cpp",
		"tf2_dll/resource_chunk.cpp",
		"tf2_dll/sensor_tf_team.cpp",
		"tf2_dll/team_messages.cpp",
		"tf2_dll/tf2_eventlog.cpp",
		"tf2_dll/tf_basecombatweapon.cpp",
		"tf2_dll/tf_basefourwheelvehicle.cpp",
		"tf2_dll/tf_client.cpp",
		"tf2_dll/tf_filters.cpp",
		"tf2_dll/tf_flare.cpp",
		"tf2_dll/tf_func_construction_yard.cpp",
		"tf2_dll/tf_func_mass_teleport.cpp",
		"tf2_dll/tf_func_no_build.cpp",
		"tf2_dll/tf_func_resource.cpp",
		"tf2_dll/tf_func_weldable_door.cpp",
		"tf2_dll/tf_hintmanager.cpp",
		"tf2_dll/tf_obj.cpp",
		"tf2_dll/tf_obj_armor_upgrade.cpp",
		"tf2_dll/tf_obj_barbed_wire.cpp",
		"tf2_dll/tf_obj_buff_station.cpp",
		"tf2_dll/tf_obj_bunker.cpp",
		"tf2_dll/tf_obj_dragonsteeth.cpp",
		"tf2_dll/tf_obj_empgenerator.cpp",
		"tf2_dll/tf_obj_explosives.cpp",
		"tf2_dll/tf_obj_manned_missilelauncher.cpp",
		"tf2_dll/tf_obj_manned_shield.cpp",
		"tf2_dll/tf_obj_mapdefined.cpp",
		"tf2_dll/tf_obj_mcv_selection_panel.cpp",
		"tf2_dll/tf_obj_mortar.cpp",
		"tf2_dll/tf_obj_powerpack.cpp",
		"tf2_dll/tf_obj_rallyflag.cpp",
		"tf2_dll/tf_obj_resourcepump.cpp",
		"tf2_dll/tf_obj_respawn_station.cpp",
		"tf2_dll/tf_obj_resupply.cpp",
		"tf2_dll/tf_obj_sandbag_bunker.cpp",
		"tf2_dll/tf_obj_selfheal.cpp",
		"tf2_dll/tf_obj_sentrygun.cpp",
		"tf2_dll/tf_obj_shieldwall.cpp",
		"tf2_dll/tf_obj_tower.cpp",
		"tf2_dll/tf_obj_tunnel.cpp",
		"tf2_dll/tf_obj_vehicleboost.cpp",
		"tf2_dll/tf_player.cpp",
		"tf2_dll/tf_player_death.cpp",
		"tf2_dll/tf_player_resource.cpp",
		"tf2_dll/tf_playerclass.cpp",
		"tf2_dll/tf_playerlocaldata.cpp",
		"tf2_dll/tf_shield.cpp",
		"tf2_dll/tf_shield_flat.cpp",
		"tf2_dll/tf_shieldgrenade.cpp",
		"tf2_dll/tf_stats.cpp",
		"tf2_dll/tf_stressentities.cpp",
		"tf2_dll/tf_team.cpp",
		"tf2_dll/tf_vehicle_battering_ram.cpp",
		"tf2_dll/tf_vehicle_flatbed.cpp",
		"tf2_dll/tf_vehicle_mortar.cpp",
		"tf2_dll/tf_vehicle_motorcycle.cpp",
		"tf2_dll/tf_vehicle_siege_tower.cpp",
		"tf2_dll/tf_vehicle_tank.cpp",
		"tf2_dll/tf_vehicle_teleport_station.cpp",
		"tf2_dll/tf_vehicle_wagon.cpp",
		"tf2_dll/tf_walker_base.cpp",
		"tf2_dll/tf_walker_ministrider.cpp",
		"tf2_dll/tf_walker_strider.cpp",
		"tf2_dll/trigger_fall.cpp",
		"tf2_dll/trigger_skybox.cpp",
		"smoke_trail.cpp",
		"basegrenade_concussion.cpp",
		"basegrenade_contact.cpp",
		"grenadethrown.cpp",
		"h_cycler.cpp",
		"monstermaker.cpp",

		src("game_shared/tf2/tf_gamemovement_chooser.cpp"),
		src("game_shared/tf2/tf_gamemovement_commando.cpp"),
		src("game_shared/tf2/tf_gamemovement_defender.cpp"),
		src("game_shared/tf2/tf_gamemovement_escort.cpp"),
		src("game_shared/tf2/tf_gamemovement_infiltrator.cpp"),
		src("game_shared/tf2/tf_gamemovement_medic.cpp"),
		src("game_shared/tf2/tf_gamemovement_pyro.cpp"),
		src("game_shared/tf2/tf_gamemovement_recon.cpp"),
		src("game_shared/tf2/tf_gamemovement_sapper.cpp"),
		src("game_shared/tf2/tf_gamemovement_sniper.cpp"),
		src("game_shared/tf2/tf_gamemovement_support.cpp"),
		src("game_shared/tf2/baseobject_shared.cpp"),
		src("game_shared/tf2/basetfcombatweapon_shared.cpp"),
		src("game_shared/tf2/basetfplayer_shared.cpp"),
		src("game_shared/tf2/basetfvehicle.cpp"),
		src("game_shared/tf2/env_laserdesignation.cpp"),
		src("game_shared/tf2/grenade_antipersonnel.cpp"),
		src("game_shared/tf2/grenade_base_empable.cpp"),
		src("game_shared/tf2/grenade_emp.cpp"),
		src("game_shared/tf2/grenade_limpetmine.cpp"),
		src("game_shared/tf2/grenade_objectsapper.cpp"),
		src("game_shared/tf2/grenade_rocket.cpp"),
		src("game_shared/tf2/grenade_stickybomb.cpp"),
		src("game_shared/tf2/plasmaprojectile.cpp"),
		src("game_shared/tf2/plasmaprojectile_shared.cpp"),
		src("game_shared/tf2/techtree.cpp"),
		src("game_shared/tf2/techtree_parse.cpp"),
		src("game_shared/tf2/tf_gamerules.cpp"),
		src("game_shared/tf2/tf_obj_base_manned_gun.cpp"),
		src("game_shared/tf2/tf_obj_basedrivergun_shared.cpp"),
		src("game_shared/tf2/tf_obj_baseupgrade_shared.cpp"),
		src("game_shared/tf2/tf_obj_driver_machinegun_shared.cpp"),
		src("game_shared/tf2/tf_obj_manned_plasmagun.cpp"),
		src("game_shared/tf2/tf_obj_manned_plasmagun_shared.cpp"),
		src("game_shared/tf2/tf_shareddefs.cpp"),
		src("game_shared/tf2/tf_shield_mobile_shared.cpp"),
		src("game_shared/tf2/tf_usermessages.cpp"),
		src("game_shared/tf2/tfclassdata_shared.cpp"),
		src("game_shared/tf2/weapon_arcwelder.cpp"),
		src("game_shared/tf2/weapon_basecombatobject.cpp"),
		src("game_shared/tf2/weapon_builder.cpp"),
		src("game_shared/tf2/weapon_combat_basegrenade.cpp"),
		src("game_shared/tf2/weapon_combat_burstrifle.cpp"),
		src("game_shared/tf2/weapon_combat_grenade.cpp"),
		src("game_shared/tf2/weapon_combat_grenade_emp.cpp"),
		src("game_shared/tf2/weapon_combat_laserrifle.cpp"),
		src("game_shared/tf2/weapon_combat_plasma_grenade_launcher.cpp"),
		src("game_shared/tf2/weapon_combat_plasmarifle.cpp"),
		src("game_shared/tf2/weapon_combat_shotgun.cpp"),
		src("game_shared/tf2/weapon_combat_usedwithshieldbase.cpp"),
		src("game_shared/tf2/weapon_combatshield.cpp"),
		src("game_shared/tf2/weapon_drainbeam.cpp"),
		src("game_shared/tf2/weapon_flame_thrower.cpp"),
		src("game_shared/tf2/weapon_gas_can.cpp"),
		src("game_shared/tf2/weapon_grenade_rocket.cpp"),
		src("game_shared/tf2/weapon_harpoon.cpp"),
		src("game_shared/tf2/weapon_limpetmine.cpp"),
		src("game_shared/tf2/weapon_minigun.cpp"),
		src("game_shared/tf2/weapon_obj_empgenerator.cpp"),
		src("game_shared/tf2/weapon_obj_rallyflag.cpp"),
		src("game_shared/tf2/weapon_objectselection.cpp"),
		src("game_shared/tf2/weapon_plasmarifle.cpp"),
		src("game_shared/tf2/weapon_repairgun.cpp"),
		src("game_shared/tf2/weapon_rocketlauncher.cpp"),
		src("game_shared/tf2/weapon_shield.cpp"),
		src("game_shared/tf2/weapon_shieldgrenade.cpp"),
		src("game_shared/tf2/weapon_twohandedcontainer.cpp"),
		src("game_shared/tf_gamemovement.cpp"),
		src("game_shared/env_meteor_shared.cpp"),
		src("game_shared/tf_reconvars.cpp"),
		src("game_shared/tf_shieldshared.cpp"),
		src("game_shared/tf_tacticalmap.cpp"),
		src("game_shared/basegrenade_shared.cpp"),
		src("game_shared/weapon_parse_default.cpp"),

		"hl2_dll/weapon_flaregun.h",
		"hl2_dll/weapon_gauss.h",
		"hl2_dll/weapon_rpg.h",
		"hl2_dll/basehlcombatweapon.h",
		"tf2_dll/tf_class_commando.h",
		"tf2_dll/tf_class_defender.h",
		"tf2_dll/tf_class_escort.h",
		"tf2_dll/tf_class_infiltrator.h",
		"tf2_dll/tf_class_medic.h",
		"tf2_dll/tf_class_pyro.h",
		"tf2_dll/tf_class_recon.h",
		"tf2_dll/tf_class_sapper.h",
		"tf2_dll/tf_class_sniper.h",
		"tf2_dll/tf_class_support.h",
		"tf2_dll/controlzone.h",
		"tf2_dll/entity_burn_effect.h",
		"tf2_dll/env_meteor.h",
		"tf2_dll/fire_damage_mgr.h",
		"tf2_dll/gasoline_blob.h",
		"tf2_dll/info_act.h",
		"tf2_dll/info_buildpoint.h",
		"tf2_dll/info_customtech.h",
		"tf2_dll/info_vehicle_bay.h",
		"tf2_dll/menu_base.h",
		"tf2_dll/npc_bug_builder.h",
		"tf2_dll/npc_bug_hole.h",
		"tf2_dll/npc_bug_warrior.h",
		"tf2_dll/order_assist.h",
		"tf2_dll/order_buildsentrygun.h",
		"tf2_dll/order_buildshieldwall.h",
		"tf2_dll/order_events.h",
		"tf2_dll/order_heal.h",
		"tf2_dll/order_helpers.h",
		"tf2_dll/order_killmortarguy.h",
		"tf2_dll/order_mortar_attack.h",
		"tf2_dll/order_player.h",
		"tf2_dll/order_repair.h",
		"tf2_dll/order_resourcepump.h",
		"tf2_dll/order_resupply.h",
		"tf2_dll/orders.h",
		"tf2_dll/ragdoll_shadow.h",
		"tf2_dll/resource_chunk.h",
		"tf2_dll/team_messages.h",
		"tf2_dll/tf_ai_hint.h",
		"tf2_dll/tf_basecombatweapon.h",
		"tf2_dll/tf_basefourwheelvehicle.h",
		"tf2_dll/tf_flare.h",
		"tf2_dll/tf_func_construction_yard.h",
		"tf2_dll/tf_func_mass_teleport.h",
		"tf2_dll/tf_func_no_build.h",
		"tf2_dll/tf_func_resource.h",
		"tf2_dll/tf_func_weldable_door.h",
		"tf2_dll/tf_hintmanager.h",
		"tf2_dll/tf_obj.h",
		"tf2_dll/tf_obj_armor_upgrade.h",
		"tf2_dll/tf_obj_barbed_wire.h",
		"tf2_dll/tf_obj_buff_station.h",
		"tf2_dll/tf_obj_bunker.h",
		"tf2_dll/tf_obj_dragonsteeth.h",
		"tf2_dll/tf_obj_empgenerator.h",
		"tf2_dll/tf_obj_manned_missilelauncher.h",
		"tf2_dll/tf_obj_mapdefined.h",
		"tf2_dll/tf_obj_mortar.h",
		"tf2_dll/tf_obj_powerpack.h",
		"tf2_dll/tf_obj_rallyflag.h",
		"tf2_dll/tf_obj_resourcepump.h",
		"tf2_dll/tf_obj_respawn_station.h",
		"tf2_dll/tf_obj_resupply.h",
		"tf2_dll/tf_obj_sandbag_bunker.h",
		"tf2_dll/tf_obj_selfheal.h",
		"tf2_dll/tf_obj_sentrygun.h",
		"tf2_dll/tf_obj_shieldwall.h",
		"tf2_dll/tf_obj_tower.h",
		"tf2_dll/tf_obj_vehicleboost.h",
		"tf2_dll/tf_player.h",
		"tf2_dll/tf_player_resource.h",
		"tf2_dll/tf_playerclass.h",
		"tf2_dll/tf_playerlocaldata.h",
		"tf2_dll/tf_shield.h",
		"tf2_dll/tf_shield_flat.h",
		"tf2_dll/tf_shieldgrenade.h",
		"tf2_dll/tf_stats.h",
		"tf2_dll/tf_team.h",
		"tf2_dll/tf_teamspawnpoint.h",
		"tf2_dll/tf_vehicle_battering_ram.h",
		"tf2_dll/tf_vehicle_flatbed.h",
		"tf2_dll/tf_vehicle_mortar.h",
		"tf2_dll/tf_vehicle_siege_tower.h",
		"tf2_dll/tf_vehicle_tank.h",
		"tf2_dll/tf_vehicle_teleport_station.h",
		"tf2_dll/tf_vehicle_wagon.h",
		"basebludgeonweapon.h",
		"cragdollmagnet.h",
		"entityflame.h",
		"h_cycler.h",
		"iscorer.h",
		"spark.h",
		"grenadethrown.h",
		"monstermaker.h",
		"physics_bone_follower.h",

		src("game_shared/tf2/tf_gamemovement_chooser.h"),
		src("game_shared/tf2/tf_gamemovement_commando.h"),
		src("game_shared/tf2/tf_gamemovement_defender.h"),
		src("game_shared/tf2/tf_gamemovement_escort.h"),
		src("game_shared/tf2/tf_gamemovement_infiltrator.h"),
		src("game_shared/tf2/tf_gamemovement_medic.h"),
		src("game_shared/tf2/tf_gamemovement_pyro.h"),
		src("game_shared/tf2/tf_gamemovement_recon.h"),
		src("game_shared/tf2/tf_gamemovement_sapper.h"),
		src("game_shared/tf2/tf_gamemovement_sniper.h"),
		src("game_shared/tf2/tf_gamemovement_support.h"),
		src("game_shared/tf2/baseobject_shared.h"),
		src("game_shared/tf2/basetfcombatweapon_shared.h"),
		src("game_shared/tf2/basetfvehicle.h"),
		src("game_shared/tf2/env_laserdesignation.h"),
		src("game_shared/tf2/gasoline_shared.h"),
		src("game_shared/tf2/grenade_antipersonnel.h"),
		src("game_shared/tf2/grenade_base_empable.h"),
		src("game_shared/tf2/grenade_emp.h"),
		src("game_shared/tf2/grenade_limpetmine.h"),
		src("game_shared/tf2/grenade_objectsapper.h"),
		src("game_shared/tf2/grenade_rocket.h"),
		src("game_shared/tf2/ihasbuildpoints.h"),
		src("game_shared/tf2/plasmaprojectile.h"),
		src("game_shared/tf2/plasmaprojectile_shared.h"),
		src("game_shared/tf2/techtree.h"),
		src("game_shared/tf2/tf_gamerules.h"),
		src("game_shared/tf2/tf_obj_base_manned_gun.h"),
		src("game_shared/tf2/tf_obj_basedrivergun_shared.h"),
		src("game_shared/tf2/tf_obj_baseupgrade_shared.h"),
		src("game_shared/tf2/tf_obj_driver_machinegun_shared.h"),
		src("game_shared/tf2/tf_obj_manned_plasmagun.h"),
		src("game_shared/tf2/tf_obj_manned_plasmagun_shared.h"),
		src("game_shared/tf2/tfclassdata_shared.h"),
		src("game_shared/tf2/weapon_basecombatobject.h"),
		src("game_shared/tf2/weapon_builder.h"),
		src("game_shared/tf2/weapon_combat_basegrenade.h"),
		src("game_shared/tf2/weapon_combat_usedwithshieldbase.h"),
		src("game_shared/tf2/weapon_combatshield.h"),
		src("game_shared/tf2/weapon_drainbeam.h"),
		src("game_shared/tf2/weapon_flame_thrower.h"),
		src("game_shared/tf2/weapon_gas_can.h"),
		src("game_shared/tf2/weapon_grenade_rocket.h"),
		src("game_shared/tf2/weapon_limpetmine.h"),
		src("game_shared/tf2/weapon_objectselection.h"),
		src("game_shared/tf2/weapon_repairgun.h"),
		src("game_shared/tf2/weapon_rocketlauncher.h"),
		src("game_shared/tf2/weapon_shield.h"),
		src("game_shared/tf2/weapon_twohandedcontainer.h"),
		src("game_shared/hl2/basehlcombatweapon_shared.h"),
		src("game_shared/tf_gamemovement.h"),
		src("game_shared/tf_movedata.h"),
		src("game_shared/basetfplayer_shared.h"),
		src("game_shared/env_meteor_shared.h"),
		src("game_shared/hl2_player_shared.h"),
		src("game_shared/mapdata_shared.h"),
		src("game_shared/ragdoll_shared.h"),
		src("game_shared/solidsetdefaults.h"),
		src("game_shared/tf_reconvars.h"),
		src("game_shared/tf_shareddefs.h"),
		src("game_shared/tf_shieldshared.h"),
		src("game_shared/tf_vehicleshared.h"),
		src("game_shared/touchlink.h"),
	}
	dofile("premake_common_filters.lua")



	filter { "configurations:Release", "files:**tf2_dll/tf_stressentities.cpp" }
		flags { "ExcludeFromBuild" }
	filter {}



	filter "configurations:Debug"
		defines { "_DEBUG", "TF2_DLL", "fopen=dont_use_fopen", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "TF2_DLL", "GAME_DLL", "sprintf=use_Q_snprintf_instead_of_sprintf", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Dynamic libs
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Dynamic libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}

--[[

	-- No precompiled headers:
--	game_shared/tf_shieldshared.cpp
--	game_shared/tf2/weapon_arcwelder.cpp

]]