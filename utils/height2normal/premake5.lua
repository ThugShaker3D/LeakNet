local prj = project("height2normal")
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
		"../common",
		src("common"),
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
	}

	files {
		"../common/cmdlib.cpp",
		"height2normal.cpp",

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
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/tgaloader.h"),
		src("public/tgawriter.h"),
		src("public/utlbuffer.h"),

		"height2normal.rc",
		"height2normal.ico",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "TGAWRITER_USE_FOPEN", "IMAGE_LOADER_NO_DXTC", "TGALOADER_USE_FOPEN", "WIN32", "_CONSOLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "TGAWRITER_USE_FOPEN", "IMAGE_LOADER_NO_DXTC", "TGALOADER_USE_FOPEN", "_CONSOLE" }
	--	linkoptions { "/SAFESEH:NO" }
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
