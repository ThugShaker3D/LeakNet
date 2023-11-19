project "tier0"
	language "C++"
	kind "SharedLib"
	targetname "tier0"
--	targetdir "%{cfg.buildcfg}"
	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	vpaths {
		["Header_Files/*"] = { "**.h", "**.hpp" },
		["Source_Files/*"] = { "**.c", "**.cpp" },
		["*"] = "premake5.lua"
	}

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

	ok, err = os.copyfile("tier0.lib", src("lib/public"))
