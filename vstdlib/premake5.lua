project "vstdlib"
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	targetdir "%{cfg.buildcfg}"
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"tier0"
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib"
	}

	files {
		"commandline.cpp",
		"KeyValuesSystem.cpp",
		"random.cpp",
		"strtools.cpp",

		src("public/mempool.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/vstdlib/**.h"),

	--	src("lib/public/tier0.lib"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT", "_WIN32" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT", "_WIN32" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.lib " .. src2("lib/public") .. "%{prj.targetname}.lib",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
		src("lib/public") .. "/%{prj.targetname}.lib",
	}

	buildinputs {
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.dll",
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.pdb",
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.lib",
	}
