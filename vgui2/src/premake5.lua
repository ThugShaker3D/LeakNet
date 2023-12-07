local prj = project("vgui_dll")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
--	targetname "%{prj.name}"
	targetname "vgui2"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { "../include/", src("public"), src("common") }
	libdirs { src("lib/public") }
	staticruntime "On"

	dependson {
		"tier0",
		"vgui_surfacelib",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vgui_surfacelib.lib",
		"vstdlib.lib",
		"winmm.lib",
	}

	files {
		"bitmap.cpp",
		"border.cpp",
		"fileimage.cpp",
		"htmlwindow.cpp",
		"inputwin32.cpp",
		"localizedstringtable.cpp",
		"memorybitmap.cpp",
		"messagelistener.cpp",
		"scheme.cpp",
		"surface.cpp",
		"system.cpp",
		"vgui.cpp",
		"vgui_internal.cpp",
		"vgui_key_translation.cpp",
		"vpanel.cpp",
		"vpanelwrapper.cpp",
	
		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		"bitmap.h",
		"fileimage.h",
		"iinputinternal.h",
		"imessagelistener.h",
		"memorybitmap.h",
		"vgui_border.h",
		"vgui_internal.h",
		"vpanel.h",

		src("common/steambootstrapper.h"),
		src("common/vgui/htmlwindow.h"),
		src("common/vgui_surfacelib/fontamalgam.h"),
		src("common/vgui_surfacelib/fontmanager.h"),
		src("common/vgui_surfacelib/win32font.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/color.h"),
		src("public/tier0/dbg.h"),
		src("public/filesystem.h"),
		src("public/ikeyvalues.h"),
		src("public/interface.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlpriorityqueue.h"),
		src("public/utlrbtree.h"),
		src("public/utlvector.h"),
		src("public/vector2d.h"),
		src("public/vgui/iborder.h"),
		src("public/vgui/iclientpanel.h"),
		src("public/vgui/ihtml.h"),
		src("public/vgui/iimage.h"),
		src("public/vgui/iinput.h"),
		src("public/vgui/ilocalize.h"),
		src("public/vgui/ipanel.h"),
		src("public/vgui/ischeme.h"),
		src("public/vgui/isurface.h"),
		src("public/vgui/isystem.h"),
		src("public/vgui/ivgui.h"),
		src("public/vgui/keyvalues.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "WIN32", "DONT_PROTECT_FILEIO_FUNCTIONS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "WIN32", "DONT_PROTECT_FILEIO_FUNCTIONS" }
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
