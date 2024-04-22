local prj = project("game_controls")
	prj.build_folders = {"lib/public"}
	language "C++"
	kind "StaticLib" -- StaticLib, ConsoleApp, WindowedApp
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("public"),
		src("common"),
		src("game_shared"),
	}
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"


	files {
		"classmenu.cpp",
		"clientmotd.cpp",
		"ClientScoreBoardDialog.cpp",
		"CommandMenu.cpp",
		"MapOverview.cpp",
		"SpectatorGUI.cpp",
		"teammenu.cpp",
		"vguitextwindow.cpp",
		"vgui_TeamFortressViewport.cpp",
		"vgui_TeamFortressViewport_msgs.cpp", -- FIXME: AdditionalIncludeDirectories for Debug: ..\..\cl_dll

		"MiniMap.h",

		src("public/cl_dll/IVGuiClientDll.h"),
		src("public/game_controls/classmenu.h"),
		src("public/game_controls/clientmotd.h"),
		src("public/game_controls/ClientScoreBoardDialog.h"),
		src("public/game_controls/iscoreboardinterface.h"),
		src("public/game_controls/ispectatorinterface.h"),
		src("public/game_controls/iviewport.h"),
		src("public/game_controls/iviewportmsgs.h"),
		src("public/game_controls/MapOverview.h"),
		src("public/game_controls/mouseoverhtmlbutton.h"),
		src("public/game_controls/mouseoverpanelbutton.h"),
		src("public/game_controls/SpectatorGUI.h"),
		src("public/game_controls/teammenu.h"),
		src("public/game_controls/utlqueue.h"),
		src("public/game_controls/vguitextwindow.h"),
		src("public/game_controls/vgui_TeamFortressViewport.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_LIB", "WIN32" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_LIB" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Static libs
		-- Copy static lib from project folder to build folder
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
		-- Symlink a library to src_main's lib folder
		"{MKDIR} " .. path.translate(src2(prj.build_folders[1])),
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Static libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.lib",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
