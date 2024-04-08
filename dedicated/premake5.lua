local prj = project("dedicated")
	prj.build_folders = {"bin"}
	language "C++"
	kind "WindowedApp" -- StaticLib, ConsoleApp, WindowedApp
--	targetname "%{prj.name}"
	targetname "hlds"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("engine"),
		src("public"),
		src("common"),
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "libcp" }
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
		"wsock32.lib",
		"winmm.lib",
	}

	files {
		"conproc.cpp",
		"filesystem.cpp",
		"launcher_int.cpp",
		"sys_common.cpp",
		"sys_windows.cpp",

		src("public/interface.cpp"),
		src("public/mathlib.cpp"),

		"callbacks.h",
		"conproc.h",
		"dedicated.h",
		"exports.h",
		"ifilesystem.h",
		"isys.h",
		"resource.h",

		src("public/basetypes.h"),
		src("public/commonmacros.h"),
		src("public/convar.h"),
		src("public/dll_state.h"),
		src("public/engine_launcher_api.h"),
		src("public/exefuncs.h"),
		src("public/filesystem.h"),
		src("public/icvar.h"),
		src("public/interface.h"),
		src("public/launcher_int.h"),
		src("public/platform/vcrmode.h"),

		"dedicated.rc",
		"netgame.ico",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "DEDICATED", "LAUNCHERONLY" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "DEDICATED", "LAUNCHERONLY" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Executables
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Executables
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.exe",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
