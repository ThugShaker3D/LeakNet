project "tier0"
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

	files {
		"dbg.cpp",
		"fasttimer.cpp",
		"mem.cpp",
		"memdbg.cpp",
		"memstd.cpp",
		"memvalidate.cpp",
		"thread.cpp",
		"vprof.cpp",

		src("public/tier0/**.h"),

		"DESKey/ALGO.H",
		"DESKey/DK2WIN32.H",

		"DESKey/ALGO32.lib",
		"DESKey/DK2WIN32.lib",
	}

	filter "system:Windows"
		files {
			"cpu.cpp",
			"platform.cpp",
			"security.cpp",
			"vcrmode.cpp",
		}
		links { "ws2_32" }
	filter {}
	
	filter "system:Linux"
		files {
			"cpu_linux.cpp",
			"platform_linux.cpp",
			"security_linux.cpp",
			"vcrmode_linux.cpp",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32" }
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
