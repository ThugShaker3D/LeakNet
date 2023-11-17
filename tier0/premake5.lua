project "tier0"
	language "C++"
	kind "SharedLib"
	targetname "tier0"
--	targetdir "%{cfg.buildcfg}"
	targetdir(buildpath("bin"))

	vpaths {
		["Header_Files/*"] = { "**.h", "**.hpp" },
		["Source_Files/*"] = { "**.c", "**.cpp" },
		["*"] = "premake5.lua"
	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	files { "tier0/**.cpp", "tier0/**.h", "tier0/**.lib" }
	removefiles { "tier0/extendedtrace.cpp", "tier0/memstats.cpp" }

	filter "system:Windows"
		removefiles { "tier0/cpu_linux.cpp", "tier0/platform_linux.cpp", "tier0/security_linux.cpp", "tier0/vcrmode_linux.cpp" }
		links { "ws2_32" }

	filter "system:Linux"
		removefiles { "tier0/cpu.cpp", "tier0/platform.cpp", "tier0/security.cpp", "tier0/vcrmode.cpp" }

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32", "_CRT_SECURE_NO_WARNINGS" }
		symbols "Full"

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32", "_CRT_SECURE_NO_WARNINGS" }
		optimize "Speed"
