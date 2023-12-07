local prj = project("playback")
	prj.build_folders = {"bin"}
	language "C++"
	kind "WindowedApp"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { "$(FrameworkSDKDir)/include", "$(WindowsSDK_IncludePath)", src("common"), src("public"), "../", src("dx9sdk/include") }
	libdirs { src("lib/common"), src("lib/public"), src("dx9sdk/lib") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"s3tc.lib",
		"d3d9.lib",
		"d3dx9.lib",
	--	"libcmt.lib",
		"legacy_stdio_definitions.lib",
	}

	files {
		"playback.cpp",

		src("public/imageloader.cpp"),
		src("public/mathlib.cpp"),
		src("public/tgawriter.cpp"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "WIN32", "SHADERAPIDX9", "TGAWRITER_USE_FOPEN", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "WIN32", "SHADERAPIDX9", "TGAWRITER_USE_FOPEN", "PROTECTED_THINGS_DISABLE" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.exe",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
