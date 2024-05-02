local prj = project("client_cstrike")
	prj.build_folders = {"cstrike/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "client"
	local tdir = "%{cfg.buildcfg}_cstrike"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		".",
		"cstrike",
		"cstrike/vgui",
		src("public"),
		src("vgui2/include"),
		src("vgui2/controls"),
		src("game_shared"),
		src("game_shared/cstrike"),
	}
	libdirs { src("lib/public"), src("lib/common") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x24000000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"vgui_controls",
		"tier0",
		"vstdlib",
		"game_controls",
	}

	-- Link a static library instead of adding it to the project
	links {
		"winmm.lib",
		"vgui_controls.lib",
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"game_controls.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_hud/fx_antlion.cpp",
		"cstrike/vgui/buymenu.cpp",
		"cstrike/vgui/buysubmenu.cpp",
		"cstrike/vgui/counterstrikeviewport.cpp",
		"cstrike/vgui/counterstrikeviewport_interface.cpp",
		"cstrike/vgui/cstrikeclassmenu.cpp",
		"cstrike/vgui/cstrikeclientscoreboard.cpp",
		"cstrike/vgui/cstrikespectatorgui.cpp",
		"cstrike/vgui/cstriketeammenu.cpp",
		"cstrike/c_cs_player.cpp",
		"cstrike/c_cs_team.cpp",
		"cstrike/c_csrootpanel.cpp",
		"cstrike/clientmode_csnormal.cpp",
		"cstrike/cs_hud_ammo.cpp",
		"cstrike/cs_hud_damageindicator.cpp",
		"cstrike/cs_hud_health.cpp",
		"cstrike/cs_hud_weaponselection.cpp",
		"cstrike/cs_in_main.cpp",
		"cstrike/cs_prediction.cpp",
		"cstrike/fx_cs_impacts.cpp",
		"cstrike/hud_account.cpp",
		"cstrike/hud_armor.cpp",
		"cstrike/hud_c4.cpp",
		"cstrike/hud_progressbar.cpp",
		"cstrike/hud_roundtimer.cpp",
		"cstrike/hud_shopping_cart.cpp",
		"cstrike/vgui_rootpanel_cs.cpp",
		"stdafx.cpp",
		"basemodviewport.cpp",
		"hud_numericdisplay.cpp",

		src("game_shared/cstrike/cs_gamemovement.cpp"),
		src("game_shared/cstrike/cs_gamerules.cpp"),
		src("game_shared/cstrike/cs_player_shared.cpp"),
		src("game_shared/cstrike/cs_playeranimstate.cpp"),
		src("game_shared/cstrike/cs_shareddefs.cpp"),
		src("game_shared/cstrike/cs_usermessages.cpp"),
		src("game_shared/cstrike/cs_weapon_parse.cpp"),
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

		"cstrike/vgui/buymenu.h",
		"cstrike/vgui/buymouseoverhtmlbutton.h",
		"cstrike/vgui/buymouseoverpanelbutton.h",
		"cstrike/vgui/buysubmenu.h",
		"cstrike/vgui/counterstrikeviewport.h",
		"cstrike/vgui/cstrikeclassmenu.h",
		"cstrike/vgui/cstrikeclientscoreboard.h",
		"cstrike/vgui/cstrikespectatorgui.h",
		"cstrike/vgui/cstriketeammenu.h",
		"cstrike/vgui/icstrikeviewport.h",
		"cstrike/vgui/icstrikeviewportmsgs.h",
		"cstrike/c_cs_player.h",
		"cstrike/c_cs_team.h",
		"cstrike/c_csrootpanel.h",
		"cstrike/clientmode_csnormal.h",
		"cstrike/mouseoverpanelbutton.h",
		"basemodviewport.h",
		"hud_numericdisplay.h",

		src("game_shared/cstrike/cs_gamerules.h"),
		src("game_shared/cstrike/cs_playeranimstate.h"),
		src("game_shared/cstrike/cs_weapon_parse.h"),
		src("game_shared/cstrike/weapon_basecsgrenade.h"),
		src("game_shared/cstrike/weapon_c4.h"),
		src("game_shared/cstrike/weapon_csbase.h"),
		src("game_shared/cstrike/weapon_csbasegun.h"),
		src("game_shared/cstrike/weapon_knife.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "_DEBUG", "fopen=dont_use_fopen", "CSTRIKE_DLL", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "CSTRIKE_DLL", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
		linkoptions { "/SAFESEH:NO" }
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



local prj = project("client_hl1")
	prj.build_folders = {"hl1/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "client"
	local tdir = "%{cfg.buildcfg}_hl1"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"hl1_hud",
		"hl2_dll",
		"hl2_hud",
		"hl2_hud/elements",
		".",
		src("public"),
		src("vgui2/include"),
		src("vgui2/controls"),
		src("game_shared"),
		src("game_shared/hl1"),
		src("game_shared/hl2"),
	}
	libdirs { src("lib/public"), src("lib/common") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x24000000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"vgui_controls",
		"tier0",
		"vstdlib",
		"game_controls",
	}

	-- Link a static library instead of adding it to the project
	links {
		"winmm.lib",
		"vgui_controls.lib",
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"game_controls.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_hud/c_antlion_dust.cpp",
		"hl2_hud/c_ar2_explosion.cpp",
		"hl2_hud/c_assassin_smoke.cpp",
		"hl2_hud/c_barnacle.cpp",
		"hl2_hud/c_barney.cpp",
		"hl2_hud/c_basehelicopter.cpp",
		"hl2_hud/c_combineguard.cpp",
		"hl2_hud/c_corpse.cpp",
		"hl2_hud/c_energy_wave.cpp",
		"hl2_hud/c_extinguisher.cpp",
		"hl2_hud/c_func_monitor.cpp",
		"hl2_hud/c_hl2_playerlocaldata.cpp",
		"hl2_hud/c_npc_hydra.cpp",
		"hl2_hud/c_npc_manhack.cpp",
		"hl2_hud/c_plasma_beam_node.cpp",
		"hl2_hud/c_point_camera.cpp",
		"hl2_hud/c_rotorwash.cpp",
		"hl2_hud/c_strider.cpp",
		"hl2_hud/c_te_concussiveexplosion.cpp",
		"hl2_hud/c_te_flare.cpp",
		"hl2_hud/c_waterlodcontrol.cpp",
		"hl2_hud/c_weapon_gravitygun.cpp",
		"hl2_hud/clientmode_hlnormal.cpp",
		"hl2_hud/energy_wave_effect.cpp",
		"hl2_hud/fx_antlion.cpp",
		"hl2_hud/fx_bugbait.cpp",
		"hl2_hud/hl_in_main.cpp",
		"hl2_hud/hl_prediction.cpp",
		"hl2_hud/hud_ammo.cpp",
		"hl2_hud/hud_battery.cpp",
		"hl2_dll/hud_damageindicator.cpp",
		"hl2_hud/hud_flashlight.cpp",
		"hl2_hud/hud_health.cpp",
		"hl2_hud/hud_weaponselection.cpp",
		"hl2_hud/shieldproxy.cpp",
		"hl2_hud/vgui_rootpanel_hl2.cpp",
		"hl2_hud/waterlodmaterialproxy.cpp",
		"hl1/hl1_c_beamfollow.cpp",
		"hl1/hl1_c_player.cpp",
		"hl1/hl1_c_rpg_rocket.cpp",
		"hl1/hl1_c_stickybolt.cpp",
		"hl1/hl1_c_weapon__stubs.cpp",
		"hl1/hl1_clientmode.cpp",
		"hl1/hl1_fx_gibs.cpp",
		"hl1/hl1_fx_impacts.cpp",
		"death.cpp",
		"hud_numericdisplay.cpp",

		src("game_shared/hl1/hl1_basecombatweapon_shared.cpp"),
		src("game_shared/hl1/hl1_gamemovement.cpp"),
		src("game_shared/hl1/hl1_gamerules.cpp"),
		src("game_shared/hl1/hl1_usermessages.cpp"),
		src("game_shared/weapon_parse_default.cpp"),

		"hl2_hud/c_corpse.h",
		"hl2_hud/c_hl2_playerlocaldata.h",
		"hl2_hud/c_point_camera.h",
		"hl2_hud/energy_wave_effect.h",
		"hl1/hl1_c_player.h",

		src("game_shared/hl1/hl1_basecombatweapon_shared.h"),
		src("game_shared/hl1/hl1_gamemovement.h"),
		src("game_shared/hl1/hl1_player_shared.h"),
		src("game_shared/hl2_shareddefs.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "HL1_CLIENT_DLL", "_DEBUG", "fopen=dont_use_fopen", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "HL1_CLIENT_DLL", "NDEBUG", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
		linkoptions { "/SAFESEH:NO" }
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



local prj = project("client_hl2")
	prj.build_folders = {"hl2/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "client"
	local tdir = "%{cfg.buildcfg}_hl2"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"hl2_dll",
		"hl2_hud",
		"hl2_hud/elements",
		".",
		src("public"),
		src("vgui2/include"),
		src("vgui2/controls"),
		src("game_shared"),
		src("game_shared/hl2"),
	}
	libdirs { src("lib/public"), src("lib/common") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x24000000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"vgui_controls",
		"tier0",
		"vstdlib",
		"game_controls",
	}

	-- Link a static library instead of adding it to the project
	links {
		"winmm.lib",
		"vgui_controls.lib",
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"game_controls.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_hud/c_antlion_dust.cpp",
		"hl2_hud/c_ar2_explosion.cpp",
		"hl2_hud/c_assassin_smoke.cpp",
		"hl2_hud/c_barnacle.cpp",
		"hl2_hud/c_barney.cpp",
		"hl2_hud/c_basehelicopter.cpp",
		"hl2_hud/c_basehlcombatweapon.cpp",
		"hl2_hud/c_basehlplayer.cpp",
		"hl2_hud/c_combineguard.cpp",
		"hl2_hud/c_corpse.cpp",
		"hl2_hud/c_energy_wave.cpp",
		"hl2_hud/c_extinguisher.cpp",
		"hl2_hud/c_func_monitor.cpp",
		"hl2_hud/c_hl2_playerlocaldata.cpp",
		"hl2_hud/c_npc_combinegunship.cpp",
		"hl2_hud/c_npc_hydra.cpp",
		"hl2_hud/c_npc_manhack.cpp",
		"hl2_hud/c_particle_storm.cpp",
		"hl2_hud/c_plasma_beam_node.cpp",
		"hl2_hud/c_point_camera.cpp",
		"hl2_hud/c_rotorwash.cpp",
		"hl2_hud/c_strider.cpp",
		"hl2_hud/c_te_concussiveexplosion.cpp",
		"hl2_hud/c_te_flare.cpp",
		"hl2_hud/c_vehicle_crane.cpp",
		"hl2_dll/c_vehicle_jeep.cpp",
		"hl2_hud/c_waterlodcontrol.cpp",
		"hl2_hud/c_weapon__stubs_hl2.cpp",
		"hl2_hud/c_weapon_gravitygun.cpp",
		"hl2_hud/c_weapon_sticklauncher.cpp",
		"hl2_hud/clientmode_hlnormal.cpp",
		"hl2_hud/energy_wave_effect.cpp",
		"hl2_hud/fx_antlion.cpp",
		"hl2_hud/fx_bugbait.cpp",
		"hl2_dll/fx_hl2_impacts.cpp",
		"hl2_hud/fx_hl2_tracers.cpp",
		"hl2_hud/hl2_clientmode.cpp",
		"hl2_hud/hl_in_main.cpp",
		"hl2_hud/hl_prediction.cpp",
		"hl2_hud/hud_ammo.cpp",
		"hl2_hud/hud_battery.cpp",
		"hl2_hud/hud_blood.cpp",
		"hl2_dll/hud_damageindicator.cpp",
		"hl2_hud/hud_flashlight.cpp",
		"hl2_hud/hud_health.cpp",
		"hl2_hud/hud_quickinfo.cpp",
		"hl2_hud/hud_suitpower.cpp",
		"hl2_hud/hud_weaponselection.cpp",
		"hl2_hud/hud_zoom.cpp",
		"hl2_hud/shieldproxy.cpp",
		"hl2_hud/vgui_rootpanel_hl2.cpp",
		"hl2_hud/waterlodmaterialproxy.cpp",
		"death.cpp",
		"hud_numericdisplay.cpp",

		src("game_shared/hl2/basehlcombatweapon_shared.cpp"),
		src("game_shared/hl2/hl2_gamerules.cpp"),
		src("game_shared/hl2/hl2_usermessages.cpp"),
		src("game_shared/hl_gamemovement.cpp"),
		src("game_shared/weapon_parse_default.cpp"),

		"hl2_hud/c_basehlplayer.h",
		"hl2_hud/c_corpse.h",
		"hl2_hud/c_hl2_playerlocaldata.h",
		"hl2_hud/c_particle_storm.h",
		"hl2_hud/c_point_camera.h",
		"hl2_hud/energy_wave_effect.h",
		"hl2_hud/hud_suitpower.h",
		"hl2_hud/hud_suitpower_old.h",
		"hud_numericdisplay.h",

		src("game_shared/hl2/hl2_gamerules.h"),
		src("game_shared/hl2_shareddefss.h"),
	}
	dofile("premake_common_filters.lua")

	filter { "configurations:Debug", "files:**hl2_hud/hud_flashlight.cpp" }
		flags { "NoPCH" }
	filter {}



	filter "configurations:Debug"
		defines { "HL2_CLIENT_DLL", "_DEBUG", "fopen=dont_use_fopen", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "HL2_CLIENT_DLL", "NDEBUG", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
		linkoptions { "/SAFESEH:NO" }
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



local prj = project("client_tf2")
	prj.build_folders = {"tf2/bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "client"
	local tdir = "%{cfg.buildcfg}_tf2"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"tf2_hud",
		".",
		src("public"),
		src("vgui2/include"),
		src("vgui2/controls"),
		src("game_shared"),
		src("statemachine"),
		src("game_shared/tf2"),
	}
	libdirs { src("lib/public"), src("lib/common") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x24000000", "/FIXED" }
	filter {}

	pchheader "cbase.h"
	pchsource "stdafx.cpp"

	dependson {
		"vgui_controls",
		"tier0",
		"vstdlib",
		"game_controls",
	}

	-- Link a static library instead of adding it to the project
	links {
		"winmm.lib",
		"vgui_controls.lib",
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"game_controls.lib",
	}



	dofile("premake_common.lua")
	files {
		"hl2_hud/fx_bugbait.cpp",
		"hl2_hud/hud_blood.cpp",
		"hl2_hud/hud_flashlight.cpp",
		"tf2_hud/c_tf_class_commando.cpp",
		"tf2_hud/c_tf_class_defender.cpp",
		"tf2_hud/c_tf_class_escort.cpp",
		"tf2_hud/c_tf_class_infiltrator.cpp",
		"tf2_hud/c_tf_class_medic.cpp",
		"tf2_hud/c_tf_class_pyro.cpp",
		"tf2_hud/c_tf_class_recon.cpp",
		"tf2_hud/c_tf_class_sapper.cpp",
		"tf2_hud/c_tf_class_sniper.cpp",
		"tf2_hud/c_tf_class_support.cpp",
		"tf2_hud/c_tf_playerclass.cpp",
		"tf2_hud/c_tf_playerclass.cpp",
		"tf2_hud/c_basecombatcharacter_tf2.cpp",
		"tf2_hud/c_basefourwheelvehicle.cpp",
		"tf2_hud/c_baseobject.cpp",
		"tf2_hud/c_basetfplayer.cpp",
		"tf2_hud/c_controlzone.cpp",
		"tf2_hud/c_demo_entities.cpp",
		"tf2_hud/c_effect_shootingstar.cpp",
		"tf2_hud/c_entity_burn_effect.cpp",
		"tf2_hud/c_env_meteor.cpp",
		"tf2_hud/c_func_construction_yard.cpp",
		"tf2_hud/c_func_resource.cpp",
		"tf2_hud/c_gasoline_blob.cpp",
		"tf2_hud/c_grenade_antipersonnel.cpp",
		"tf2_hud/c_grenade_limpetmine.cpp",
		"tf2_hud/c_grenade_objectsapper.cpp",
		"tf2_hud/c_grenade_rocket.cpp",
		"tf2_hud/c_harpoon.cpp",
		"tf2_hud/c_hint_events.cpp",
		"tf2_hud/c_info_act.cpp",
		"tf2_hud/c_info_customtech.cpp",
		"tf2_hud/c_maker_bughole.cpp",
		"tf2_hud/c_obj_barbed_wire.cpp",
		"tf2_hud/c_obj_base_manned_gun.cpp",
		"tf2_hud/c_obj_buff_station.cpp",
		"tf2_hud/c_obj_bunker.cpp",
		"tf2_hud/c_obj_dragonsteeth.cpp",
		"tf2_hud/c_obj_empgenerator.cpp",
		"tf2_hud/c_obj_explosives.cpp",
		"tf2_hud/c_obj_manned_missilelauncher.cpp",
		"tf2_hud/c_obj_manned_shield.cpp",
		"tf2_hud/c_obj_mapdefined.cpp",
		"tf2_hud/c_obj_mcv_selection_panel.cpp",
		"tf2_hud/c_obj_mortar.cpp",
		"tf2_hud/c_obj_powerpack.cpp",
		"tf2_hud/c_obj_rallyflag.cpp",
		"tf2_hud/c_obj_resourcepump.cpp",
		"tf2_hud/c_obj_respawn_station.cpp",
		"tf2_hud/c_obj_resupply.cpp",
		"tf2_hud/c_obj_sandbag_bunker.cpp",
		"tf2_hud/c_obj_selfheal.cpp",
		"tf2_hud/c_obj_shieldwall.cpp",
		"tf2_hud/c_obj_tower.cpp",
		"tf2_hud/c_obj_tunnel.cpp",
		"tf2_hud/c_obj_vehicleboost.cpp",
		"tf2_hud/c_objectsentrygun.cpp",
		"tf2_hud/c_order.cpp",
		"tf2_hud/c_order_assist.cpp",
		"tf2_hud/c_order_buildsentrygun.cpp",
		"tf2_hud/c_order_buildshieldwall.cpp",
		"tf2_hud/c_order_heal.cpp",
		"tf2_hud/c_order_killmortarguy.cpp",
		"tf2_hud/c_order_mortar_attack.cpp",
		"tf2_hud/c_order_player.cpp",
		"tf2_hud/c_order_repair.cpp",
		"tf2_hud/c_order_resourcepump.cpp",
		"tf2_hud/c_order_respawnstation.cpp",
		"tf2_hud/c_order_resupply.cpp",
		"tf2_hud/c_ragdoll_shadow.cpp",
		"tf2_hud/c_resource_chunk.cpp",
		"tf2_hud/c_shield.cpp",
		"tf2_hud/c_shield_flat.cpp",
		"tf2_hud/c_tf2rootpanel.cpp",
		"tf2_hud/c_tf_basecombatweapon.cpp",
		"tf2_hud/c_tf_basehint.cpp",
		"tf2_hud/c_tf_flare.cpp",
		"tf2_hud/c_tf_hintmanager.cpp",
		"tf2_hud/c_tf_hints.cpp",
		"tf2_hud/c_tfplayerresource.cpp",
		"tf2_hud/c_tfteam.cpp",
		"tf2_hud/c_vehicle_battering_ram.cpp",
		"tf2_hud/c_vehicle_flatbed.cpp",
		"tf2_hud/c_vehicle_mortar.cpp",
		"tf2_hud/c_vehicle_motorcycle.cpp",
		"tf2_hud/c_vehicle_siege_tower.cpp",
		"tf2_hud/c_vehicle_tank.cpp",
		"tf2_hud/c_vehicle_teleport_station.cpp",
		"tf2_hud/c_vehicle_wagon.cpp",
		"tf2_hud/c_walker_base.cpp",
		"tf2_hud/c_walker_ministrider.cpp",
		"tf2_hud/c_walker_strider.cpp",
		"tf2_hud/c_weapon__stubs_tf2.cpp",
		"tf2_hud/c_weapon_builder.cpp",
		"tf2_hud/c_weapon_twohandedcontainer.cpp",
		"tf2_hud/clientmode_commander.cpp",
		"tf2_hud/clientmode_tfbase.cpp",
		"tf2_hud/clientmode_tfnormal.cpp",
		"tf2_hud/commanderoverlay.cpp",
		"tf2_hud/commanderoverlaypanel.cpp",
		"tf2_hud/env_objecteffects.cpp",
		"tf2_hud/fx_tf2_blood.cpp",
		"tf2_hud/fx_tf2_buildeffects.cpp",
		"tf2_hud/fx_tf2_impacts.cpp",
		"tf2_hud/fx_tf2_tracers.cpp",
		"tf2_hud/ground_line.cpp",
		"tf2_hud/hintitembase.cpp",
		"tf2_hud/hintitemobjectbase.cpp",
		"tf2_hud/hintitemorderbase.cpp",
		"tf2_hud/hud_ammo.cpp",
		"tf2_hud/hud_commander_statuspanel.cpp",
		"tf2_hud/hud_damageindicator.cpp",
		"tf2_hud/hud_deathnotice.cpp",
		"tf2_hud/hud_emp.cpp",
		"tf2_hud/hud_health.cpp",
		"tf2_hud/hud_minimap.cpp",
		"tf2_hud/hud_numeric.cpp",
		"tf2_hud/hud_orders.cpp",
		"tf2_hud/hud_resources.cpp",
		"tf2_hud/hud_target_id.cpp",
		"tf2_hud/hud_targetreticle.cpp",
		"tf2_hud/hud_technologytreedoc.cpp",
		"tf2_hud/hud_timer.cpp",
		"tf2_hud/hud_vehicle_role.cpp",
		"tf2_hud/hud_weaponselection.cpp",
		"tf2_hud/infiltratorcamomaterialproxy.cpp",
		"tf2_hud/mapdata.cpp",
		"tf2_hud/minimap_players.cpp",
		"tf2_hud/minimap_resourcezone.cpp",
		"tf2_hud/minimap_trace.cpp",
		"tf2_hud/objectbuildalphaproxy.cpp",
		"tf2_hud/objectcontrolpanel.cpp",
		"tf2_hud/overlay_orders.cpp",
		"tf2_hud/panel_effects.cpp",
		"tf2_hud/paneleffect.cpp",
		"tf2_hud/playerandobjectenumerator.cpp",
		"tf2_hud/playeroverlay.cpp",
		"tf2_hud/playeroverlayclass.cpp",
		"tf2_hud/playeroverlayhealth.cpp",
		"tf2_hud/playeroverlayname.cpp",
		"tf2_hud/playeroverlayselected.cpp",
		"tf2_hud/playeroverlaysquad.cpp",
		"tf2_hud/proxy_shield.cpp",
		"tf2_hud/proxy_sunroof.cpp",
		"tf2_hud/proxytfplayer.cpp",
		"tf2_hud/resourcezoneoverlay.cpp",
		"tf2_hud/respawnwavevguiscreen.cpp",
		"tf2_hud/teammaterialproxy.cpp",
		"tf2_hud/tf_clientmode.cpp",
		"tf2_hud/tf_in_main.cpp",
		"tf2_hud/tf_prediction.cpp",
		"tf2_hud/vgui_healthbar.cpp",
		"tf2_hud/vgui_rootpanel_tf2.cpp",
		"tf2_hud/vgui_rotation_slider.cpp",
		"tf2_hud/vguiscreenvehiclebay.cpp",
		"thermalmaterialproxy.cpp",
		"vgui_entityimagepanel.cpp",
		"vgui_entitypanel.cpp",
		"vgui_imagehealthpanel.cpp",
		"teambitmapimage.cpp",

		src("game_shared/tf2/tfclassdata_shared.cpp"),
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
		src("game_shared/tf2/grenade_base_empable.cpp"),
		src("game_shared/tf2/grenade_emp.cpp"),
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
		src("game_shared/tf2/weapon_arcwelder.cpp"),
		src("game_shared/tf2/weapon_basecombatobject.cpp"),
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
		src("game_shared/tf2/weapon_obj_rallyflag.cpp"),
		src("game_shared/tf2/weapon_objectselection.cpp"),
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
		src("game_shared/weapon_parse_default.cpp"),
		src("dlls/tf2_dll/c_obj_armor_upgrade.cpp"), -- wtf

		"tf2_hud/c_tf_class_commando.h",
		"tf2_hud/c_tf_class_defender.h",
		"tf2_hud/c_tf_class_escort.h",
		"tf2_hud/c_tf_class_infiltrator.h",
		"tf2_hud/c_tf_class_medic.h",
		"tf2_hud/c_tf_class_pyro.h",
		"tf2_hud/c_tf_class_recon.h",
		"tf2_hud/c_tf_class_sapper.h",
		"tf2_hud/c_tf_class_sniper.h",
		"tf2_hud/c_tf_class_support.h",
		"tf2_hud/c_tf_playerclass.h",
		"tf2_hud/c_basefourwheelvehicle.h",
		"tf2_hud/c_basetfplayer.h",
		"tf2_hud/c_controlzone.h",
		"tf2_hud/c_demo_entities.h",
		"tf2_hud/c_effect_shootingstar.h",
		"tf2_hud/c_entity_burn_effect.h",
		"tf2_hud/c_env_meteor.h",
		"tf2_hud/c_func_resource.h",
		"tf2_hud/c_gasoline_blob.h",
		"tf2_hud/c_info_act.h",
		"tf2_hud/c_obj_barbed_wire.h",
		"tf2_hud/c_obj_base_manned_gun.h",
		"tf2_hud/c_obj_mapdefined.h",
		"tf2_hud/c_obj_resourcepump.h",
		"tf2_hud/c_obj_respawn_station.h",
		"tf2_hud/c_obj_sentrygun.h",
		"tf2_hud/c_order.h",
		"tf2_hud/c_order_assist.h",
		"tf2_hud/c_order_buildsentrygun.h",
		"tf2_hud/c_order_buildshieldwall.h",
		"tf2_hud/c_order_heal.h",
		"tf2_hud/c_order_killmortarguy.h",
		"tf2_hud/c_order_mortar_attack.h",
		"tf2_hud/c_order_player.h",
		"tf2_hud/c_order_repair.h",
		"tf2_hud/c_order_resourcepump.h",
		"tf2_hud/c_order_respawnstation.h",
		"tf2_hud/c_shield.h",
		"tf2_hud/c_tf2rootpanel.h",
		"tf2_hud/c_tf_basecombatweapon.h",
		"tf2_hud/c_tf_basehint.h",
		"tf2_hud/c_tf_hintmanager.h",
		"tf2_hud/c_tf_hints.h",
		"tf2_hud/c_tfplayerlocaldata.h",
		"tf2_hud/c_tfplayerresource.h",
		"tf2_hud/c_tfteam.h",
		"tf2_hud/c_vehicle_tank.h",
		"tf2_hud/c_weapon_builder.h",
		"tf2_hud/clientmode_tfbase.h",
		"tf2_hud/clientmode_tfnormal.h",
		"tf2_hud/commanderoverlaypanel.h",
		"tf2_hud/env_objecteffects.h",
		"tf2_hud/hintitemobjectbase.h",
		"tf2_hud/hintitemorderbase.h",
		"tf2_hud/hud_ammo.h",
		"tf2_hud/hud_commander_statuspanel.h",
		"tf2_hud/hud_minimap.h",
		"tf2_hud/hud_numeric.h",
		"tf2_hud/hud_orders.h",
		"tf2_hud/hud_targetreticle.h",
		"tf2_hud/hud_technologytreedoc.h",
		"tf2_hud/hud_timer.h",
		"tf2_hud/hud_vehicle_role.h",
		"tf2_hud/itfhintitem.h",
		"tf2_hud/iusesmortarpanel.h",
		"tf2_hud/minimap_trace.h",
		"tf2_hud/objectcontrolpanel.h",
		"tf2_hud/paneleffect.h",
		"tf2_hud/playerandobjectenumerator.h",
		"tf2_hud/playeroverlay.h",
		"tf2_hud/playeroverlayclass.h",
		"tf2_hud/playeroverlayhealth.h",
		"tf2_hud/playeroverlayname.h",
		"tf2_hud/playeroverlayselected.h",
		"tf2_hud/playeroverlaysquad.h",
		"tf2_hud/vgui_rotation_slider.h",
		"hl2_hud/c_basehlplayer.h",

		src("game_shared/tf2/tf_gamemovement_chooser.h"),
		src("game_shared/tf2/tf_gamemovement_commando.h"),
		src("game_shared/tf2/tf_gamemovement_defender.h"),
		src("game_shared/tf2/tf_gamemovement_escort.h"),
		src("game_shared/tf2/tf_gamemovement_infiltrator.h"),
		src("game_shared/tf2/tf_gamemovement_medic.h"),
		src("game_shared/tf2/tf_gamemovement_pyro.h"),
		src("game_shared/tf2/tf_gamemovement_recon.h"),
		src("game_shared/tf2/tf_gamemovement_sniper.h"),
		src("game_shared/tf2/tf_gamemovement_support.h"),
		src("game_shared/tf2/baseobject_shared.h"),
		src("game_shared/tf2/basetfcombatweapon_shared.h"),
		src("game_shared/tf2/basetfvehicle.h"),
		src("game_shared/tf2/env_laserdesignation.h"),
		src("game_shared/tf2/gasoline_shared.h"),
		src("game_shared/tf2/grenade_base_empable.h"),
		src("game_shared/tf2/grenade_emp.h"),
		src("game_shared/tf2/plasmaprojectile.h"),
		src("game_shared/tf2/plasmaprojectile_shared.h"),
		src("game_shared/tf2/techtree.h"),
		src("game_shared/tf2/tf_gamerules.h"),
		src("game_shared/tf2/tf_hints.h"),
		src("game_shared/tf2/tf_obj_base_manned_gun.h"),
		src("game_shared/tf2/tf_obj_basedrivergun_shared.h"),
		src("game_shared/tf2/tf_obj_baseupgrade_shared.h"),
		src("game_shared/tf2/tf_obj_driver_machinegun_shared.h"),
		src("game_shared/tf2/tfclassdata_shared.h"),
		src("game_shared/tf2/vehicle_mortar_shared.h"),
		src("game_shared/tf2/weapon_basecombatobject.h"),
		src("game_shared/tf2/weapon_combat_basegrenade.h"),
		src("game_shared/tf2/weapon_combat_usedwithshieldbase.h"),
		src("game_shared/tf2/weapon_combatshield.h"),
		src("game_shared/tf2/weapon_drainbeam.h"),
		src("game_shared/tf2/weapon_flame_thrower.h"),
		src("game_shared/tf2/weapon_gas_can.h"),
		src("game_shared/tf2/weapon_grenade_rocket.h"),
		src("game_shared/tf2/weapon_repairgun.h"),
		src("game_shared/tf2/weapon_rocketlauncher.h"),
		src("game_shared/tf2/weapon_twohandedcontainer.h"),
		src("game_shared/basetfplayer_shared.h"),
		src("game_shared/env_meteor_shared.h"),
		src("game_shared/tf_gamemovement.h"),
		src("game_shared/tf_movedata.h"),
		src("game_shared/tf_reconvars.h"),
		src("game_shared/tf_shareddefs.h"),
		src("game_shared/tf_shieldshared.h"),
		src("game_shared/tf_vehicleshared.h"),
		src("game_shared/basecombatweapon_shared.h"),
	}
	dofile("premake_common_filters.lua")



	filter "configurations:Debug"
		defines { "TF2_CLIENT_DLL", "_DEBUG", "fopen=dont_use_fopen", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "TF2_CLIENT_DLL", "NDEBUG", "NO_STRING_T", "CLIENT_DLL", "_WINDOWS", "VECTOR", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
		linkoptions { "/SAFESEH:NO" }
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