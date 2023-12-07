local prj = project("gameui")
	prj.build_folders = {"tf2/bin", "hl2/bin", "hl1/bin", "cstrike/bin"}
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
		src("vgui2/include"),
		src("vgui2/controls"),
		src("public"),
		src("common"),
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
		"ws2_32.lib",
		"tier0.lib",
		"vgui_controls.lib",
		"vstdlib.lib",
	}

	files {
		"backgroundmenubutton.cpp",
		"basepanel.cpp",
		"bitmapimagepanel.cpp",
		"changegamedialog.cpp",
		"commandcheckbutton.cpp",
		"contentcontroldialog.cpp",
		"createmultiplayergamebotpage.cpp",
		"createmultiplayergamedialog.cpp",
		"createmultiplayergamegameplaypage.cpp",
		"createmultiplayergameserverpage.cpp",
		"cvarnegatecheckbutton.cpp",
		"cvarslider.cpp",
		"cvartextentry.cpp",
		"cvartogglecheckbutton.cpp",
		"gameconsole.cpp",
		"gameconsoledialog.cpp",
		"gameui_interface.cpp",
		"helpdialog.cpp",
		"keytogglecheckbutton.cpp",
		"labeledcommandcombobox.cpp",
		"loadgamedialog.cpp",
		"loadingdialog.cpp",
		"logofile.cpp",
		"modinfo.cpp",
		"multiplayeradvanceddialog.cpp",
		"newgamedialog.cpp",
		"optionsdialog.cpp",
		"optionssubadvanced.cpp",
		"optionssubaudio.cpp",
		"optionssubkeyboard.cpp",
		"optionssubmouse.cpp",
		"optionssubmultiplayer.cpp",
		"optionssubvideo.cpp",
		"optionssubvoice.cpp",
		"panellistpanel.cpp",
		"playerlistdialog.cpp",
		"rungameengine.cpp",
		"savegamedialog.cpp",
		"scriptobject.cpp",
		"steampassworddialog.cpp",
		"sys_utils.cpp",
		"taskbar.cpp",
		"taskbutton.cpp",
		"vcontrolslistpanel.cpp",
		"vguisystemmoduleloader.cpp",

		src("common/gameui/objectlist.cpp"),
		src("common/gameui/random.cpp"),
		src("public/checksum_md5.cpp"),
		src("public/convar.cpp"),
		src("public/interface.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
		src("tracker/common/msgbuffer.cpp"),
		src("tracker/common/netapi.cpp"),
		src("tracker/common/socket.cpp"),
	
		"backgroundmenubutton.h",
		"basepanel.h",
		"bitmapimagepanel.h",
		"changegamedialog.h",
		"commandcheckbutton.h",
		"contentcontrolbutton.h",
		"createmultiplayergamedialog.h",
		"createmultiplayergamegameplaypage.h",
		"createmultiplayergameserverpage.h",
		"cvarnegatecheckbutton.h",
		"cvarslider.h",
		"cvartextentry.h",
		"cvartogglecheckbutton.h",
		"demoeditdialog.h",
		"demoeventsdialog.h",
		"demoplayerdialog.h",
		"demoplayerfiledialog.h",
		"gameconsole.h",
		"gameconsoledialog.h",
		"gameui_interface.h",
		"helpdialog.h",
		"keytogglecheckbutton.h",
		"labeledcommandcombobox.h",
		"loadgamedialog.h",
		"loadingdialog.h",
		"modinfo.h",
		"multiplayeradvanceddialog.h",
		"newgamedialog.h",
		"optionsdialog.h",
		"optionssubadvanced.h",
		"optionssubaudio.h",
		"optionssubkeyboard.h",
		"optionssubmouse.h",
		"optionssubmultiplayer.h",
		"optionssubvideo.h",
		"optionssubvoice.h",
		"panellistpanel.h",
		"playerlistdialog.h",
		"savegamedialog.h",
		"scriptobject.h",
		"steampassworddialog.h",
		"sys_utils.h",
		"taskbar.h",
		"taskbutton.h",
		"taskframe.h",
		"vcontrolslistpanel.h",
		"vguisystemmoduleloader.h",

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
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "GAMEUI_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "GAMEUI_EXPORTS" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",

		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[2]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[2]) .. "%{prj.targetname}.pdb",

		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[3]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[3]) .. "%{prj.targetname}.pdb",

		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[4]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[4]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",

		buildpath(prj.build_folders[2]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[2]) .. "/%{prj.targetname}.pdb",

		buildpath(prj.build_folders[3]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[3]) .. "/%{prj.targetname}.pdb",

		buildpath(prj.build_folders[4]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[4]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
