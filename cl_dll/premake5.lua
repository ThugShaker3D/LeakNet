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
		"cstrike/VGUI/buymenu.cpp",
		"cstrike/VGUI/buysubmenu.cpp",
		"cstrike/VGUI/counterstrikeviewport.cpp",
		"cstrike/VGUI/counterstrikeviewport_interface.cpp",
		"cstrike/VGUI/cstrikeclassmenu.cpp",
		"cstrike/VGUI/cstrikeclientscoreboard.cpp",
		"cstrike/VGUI/cstrikespectatorgui.cpp",
		"cstrike/VGUI/cstriketeammenu.cpp",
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
		"BaseModViewport.cpp",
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

		"cstrike/VGUI/buymenu.h",
		"cstrike/VGUI/buymouseoverhtmlbutton.h",
		"cstrike/VGUI/buymouseoverpanelbutton.h",
		"cstrike/VGUI/buysubmenu.h",
		"cstrike/VGUI/counterstrikeviewport.h",
		"cstrike/VGUI/cstrikeclassmenu.h",
		"cstrike/VGUI/cstrikeclientscoreboard.h",
		"cstrike/VGUI/cstrikespectatorgui.h",
		"cstrike/VGUI/cstriketeammenu.h",
		"cstrike/VGUI/icstrikeviewport.h",
		"cstrike/VGUI/icstrikeviewportmsgs.h",
		"cstrike/c_cs_player.h",
		"cstrike/c_cs_team.h",
		"cstrike/c_csrootpanel.h",
		"cstrike/clientmode_csnormal.h",
		"cstrike/mouseoverpanelbutton.h",
		"BaseModViewport.h",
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



