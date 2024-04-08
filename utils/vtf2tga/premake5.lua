local prj = project("vtf2tga")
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
		"s3tc.lib",
	}

	files {
		"vtf2tga.cpp",

		src("public/imageloader.cpp"),
		src("public/mathlib.cpp"),
		src("public/tgawriter.cpp"),
		src("public/utlbuffer.cpp"),

		src("public/imageloader.h"),
		src("public/tgawriter.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "TGAWRITER_USE_FOPEN", "WIN32", "_CONSOLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "TGAWRITER_USE_FOPEN", "WIN32", "_CONSOLE" }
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
