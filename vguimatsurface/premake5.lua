local prj = project("vguimatsurface")
	prj.build_folders = {"bin"}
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
		src("vgui2/controls"),
		src("common/materialsystem"),
		src("vgui2/include"),
		src("common"),
		src("public"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBCMT", "libcd" } -- VXP: NOTE: Seems like Debug compiles just fine without it
	staticruntime "On"

	dependson {
		"tier0",
		"vgui_controls",
		"vgui_surfacelib",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vgui_controls.lib",
		"vgui_surfacelib.lib",
		"vstdlib.lib",
	}

	files {
		"clip2d.cpp",
		"cursor.cpp",
		"fonttexturecache.cpp",
		"input.cpp",
		"matsystemsurface.cpp",
		"texturedictionary.cpp",
		"vguimatsurfacestats.cpp",

		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),
		src("vgui2/src/htmlwindow.cpp"),
		src("vgui2/src/memorybitmap.cpp"),
		src("vgui2/src/vgui_key_translation.cpp"),
	
		"clip2d.h",
		"cursor.h",
		"fonttexturecache.h",
		"input.h",
		"matsystemsurface.h",
		"texturedictionary.h",
		"vguimatsurface.h",
		"vguimatsurfacestats.h",

		src("common/vgui/htmlwindow.h"),
		src("common/vgui_surfacelib/fontamalgam.h"),
		src("common/vgui_surfacelib/fontmanager.h"),
		src("common/vgui_surfacelib/win32font.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/characterset.h"),
		src("public/checksum_crc.h"),
		src("public/commonmacros.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/icreatevfont.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/materialsystem/imaterial.h"),
		src("public/materialsystem/imaterialsystem.h"),
		src("public/materialsystem/imaterialvar.h"),
		src("public/materialsystem/imesh.h"),
		src("public/materialsystem/itexture.h"),
		src("public/pixelwriter.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vguimatsurface/imatsystemsurface.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
		src("public/vtf/vtf.h"),
		src("vgui2/src/vgui_key_translation.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "BENCHMARK", "_USRDLL", "_WINDOWS", "fopen=dont_use_fopen", "VGUIMATSURFACE_DLL_EXPORT", "GAMEUI_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "ENABLE_HTMLWINDOW", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "BENCHMARK", "_USRDLL", "_WINDOWS", "fopen=dont_use_fopen", "VGUIMATSURFACE_DLL_EXPORT", "GAMEUI_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "ENABLE_HTMLWINDOW", "PROTECTED_THINGS_ENABLE" }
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
