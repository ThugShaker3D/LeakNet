local prj = project("launcher")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("dxsdk/include"),
		src("common"),
		src("public"),
		src("vgui2/include"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"winmm.lib",
		"wsock32.lib",
	}

	files {
		"filesystem.cpp",
		"launcher.cpp",

		src("public/interface.cpp"),
		src("public/registry.cpp"),
		src("public/tier0/memoverride.cpp"),

		"ifilesystem.h",

		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/dbg/dbg.h"),
		src("public/engine_launcher_api.h"),
		src("public/filesystem.h"),
		src("public/interface.h"),
		src("public/iregistry.h"),
		src("public/platform/fasttimer.h"),
		src("public/platform/platform.h"),
		src("public/platform/vcrmode.h"),
		src("public/platform/vcr_shared.h"),
		src("public/vector2d.h"),
		src("public/vgui/keycode.h"),
		src("public/vgui/mousecode.h"),
		src("public/vgui/vgui.h"),
		src("public/vstdlib/icommandline.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "WIN32", "_WINDOWS", "LAUNCHERONLY" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS", "LAUNCHERONLY" }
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
