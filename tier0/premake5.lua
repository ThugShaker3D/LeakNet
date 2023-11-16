project "tier0"
	language "C++"
	kind "SharedLib"
	targetname "tier0"
--	targetdir "%{cfg.buildcfg}"
	targetdir(buildpath("bin"))

	files { "public/tier0/**.h", "tier0/**.cpp", "tier0/DESKey/**.h", "tier0/DESKey/**.lib" }
	removefiles { "tier0/extendedtrace.cpp", "tier0/memstats.cpp" }

	includedirs { "common", "public" }

	buildmessage "Publishing to target directory (../../bin/)..."
	buildcommands {
		"if exist ../../bin/tier0.dll attrib -r ../../bin/tier0.dll",
		"if not exist ../../bin/ mkdir ../../bin/",
		"copy \"$(TargetPath)\" ../../bin/tier0.dll",
		"if exist \"$(TargetDir)tier0.pdb\" copy \"$(TargetDir)tier0.pdb\" ../../bin/tier0.pdb",
		"",
		"call ../filecopy.bat \"$(TargetPath)\" \"$(ProjectDir)../../TrackerServer/$(TargetName)$(TargetExt)\"",
		"call ../filecopy.bat \"$(TargetDir)$(TargetName).pdb\" \"../../TrackerServer/$(TargetName).pdb\"",
		"",
		"if exist ../lib/public/tier0.lib attrib -r ../lib/public/tier0.lib",
		"if exist \"$(TargetDir)tier0.lib\" copy \"$(TargetDir)tier0.lib\" ../lib/public/tier0.lib",
	}
	buildoutputs {
		"../../bin/tier0.dll",
		"../../bin/tier0.pdb",
		"../lib/public/tier0.lib",
		"../../TrackerServer/$(TargetName)$(TargetExt)",
		"../../TrackerServer/$(TargetName).pdb",
	}
	buildinputs {
		"$(TargetDir)$(TargetName)$(TargetExt)",
		"$(TargetDir)$(TargetName).pdb",
	}

	filter "system:Windows"
		removefiles { "tier0/cpu_linux.cpp", "tier0/platform_linux.cpp", "tier0/security_linux.cpp", "tier0/vcrmode_linux.cpp" }
	
	filter "system:Linux"
		removefiles { "tier0/cpu.cpp", "tier0/platform.cpp", "tier0/security.cpp", "tier0/vcrmode.cpp" }

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32", "_CRT_SECURE_NO_WARNINGS" }
		symbols "On"
		staticruntime "On"
	--	runtime "Debug"

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "TIER0_DLL_EXPORT", "_WIN32", "_CRT_SECURE_NO_WARNINGS" }
		optimize "On"
		staticruntime "On"
