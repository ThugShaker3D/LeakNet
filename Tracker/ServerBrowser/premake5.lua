local prj = project("serverbrowser")
	prj.build_folders = {"platform/servers"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("public"),
		src("tracker/public"),
		src("common"),
		src("tracker/common"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "LIBCMT" }
	staticruntime "On"

	dependson {
		"tier0",
		"vgui_controls",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"wsock32.lib",
		"tier0.lib",
		"vgui_controls.lib",
		"vstdlib.lib",
	}

	files {
		"../common/msgbuffer.cpp",
		"../common/netapi.cpp",
		"../common/socket.cpp",
		"../common/util.cpp",
		"basegamespage.cpp",
		"dialogaddserver.cpp",
		"dialoggameinfo.cpp",
		"dialogserverpassword.cpp",
		"favoritegames.cpp",
		"friendsgames.cpp",
		"internetgames.cpp",
		"lanbroadcastmsghandler.cpp",
		"langames.cpp",
		"mastermsghandler.cpp",
		"modlist.cpp",
		"serverbrowser.cpp",
		"serverbrowserdialog.cpp",
		"servercontextmenu.cpp",
		"serverlist.cpp",
		"serverlistcompare.cpp",
		"servermsghandlerdetails.cpp",
		"spectategames.cpp",

		src("common/gameui/random.cpp"),
		src("common/info_key.cpp"),
		src("public/interface.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
	
		"basegamespage.h",
		"dialogaddserver.h",
		"dialoggameinfo.h",
		"dialogserverpassword.h",
		"favoritegames.h",
		"friendsgames.h",
		"internetgames.h",
		"lanbroadcastmsghandler.h",
		"langames.h",
		"modlist.h",
		"serverbrowser.h",
		"serverbrowserdialog.h",
		"servercontextmenu.h",
		"serverlist.h",
		"serverlistcompare.h",
		"servermsghandlerdetails.h",
		"spectategames.h",

		src("common/gameui/igameui.h"),
		src("common/gameui/objectlist.h"),
		src("common/gameui/random.h"),
		src("common/iobjectcontainer.h"),
		src("common/irungameengine.h"),
		src("common/ivguimodule.h"),
		src("common/ivguimoduleloader.h"),
		src("public/baseui/ibaseui.h"),
		src("public/baseui/igameconsole.h"),
		src("public/baseui/igameclientexports.h"),
		src("public/interface.h"),
		src("tracker/common/trackermessageflags.h"),
		src("vgui2/src/memorybitmap.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "SERVERBROWSER_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "SERVERBROWSER_EXPORTS" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
