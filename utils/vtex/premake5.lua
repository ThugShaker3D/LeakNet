local prj = project("vtex")
	prj.build_folders = {"bin"}
	language "C++"
	kind "ConsoleApp" -- StaticLib, ConsoleApp, WindowedApp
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
		src("common/materialsystem"),
		"../common",
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	dependson {
		"tier0",
		"vstdlib",
		"vtf",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"vtf.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"vtex.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/tgaloader.cpp"),
		src("public/tgawriter.cpp"),
		src("public/utlbuffer.cpp"),

		"resource.h",

		src("public/characterset.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/interface.h"),

		"vtex.rc",
		"vtex.ico",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "TGAWRITER_USE_FOPEN", "TGALOADER_USE_FOPEN", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "TGAWRITER_USE_FOPEN", "TGALOADER_USE_FOPEN", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Executables
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Executables
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



local prj = project("vtex_dll")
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
		src("public"),
		src("common"),
		src("common/materialsystem"),
		"../common",
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "LIBC", "libcd" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	dependson {
		"tier0",
		"vstdlib",
		"vtf",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"vtf.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"vtex.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/tgaloader.cpp"),
		src("public/tgawriter.cpp"),
		src("public/utlbuffer.cpp"),

		src("public/ivtex.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "TGAWRITER_USE_FOPEN", "TGALOADER_USE_FOPEN", "VTEX_DLL", "_WINDOWS", "_USRDLL", "VTEX_DLL_EXPORTS", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "TGAWRITER_USE_FOPEN", "TGALOADER_USE_FOPEN", "VTEX_DLL", "_WINDOWS", "_USRDLL", "VTEX_DLL_EXPORTS", "PROTECTED_THINGS_DISABLE" }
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
