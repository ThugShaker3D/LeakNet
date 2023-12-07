local prj = project("vvis_launcher")
	prj.build_folders = {"bin"}
	language "C++"
	kind "ConsoleApp"
	targetname "vvis"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

--	pchheader "stdafx.h"
--	pchsource "stdafx.cpp"
	includedirs {
		"../common",
		src("public"),
		src("common"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBCMT", "libcd" }
	staticruntime "On"

	dependson {
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"vstdlib.lib",
	--	"legacy_stdio_definitions.lib",
	}

	files {
		"stdafx.cpp",
		"vvis_launcher.cpp",

		src("public/interface.cpp"),
	
		"stdafx.h",

		src("public/interface.h"),

		"readme.txt",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN32", "_CONSOLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_CONSOLE" }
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
