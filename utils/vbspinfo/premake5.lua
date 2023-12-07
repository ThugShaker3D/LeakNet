local prj = project("vbspinfo")
	prj.build_folders = {"bin"}
	language "C++"
	kind "ConsoleApp"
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
--	ignoredefaultlibraries { "LIBCMT", "libcd" }
	staticruntime "On"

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
		"../common/bsplib.cpp",
		"../common/cmdlib.cpp",
		"../common/scriplib.cpp",
		"vbspinfo.cpp",

		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/characterset.h"),
		src("public/checksum_crc.h"),
		src("public/filesystem_helpers.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_CONSOLE", "DONT_PROTECT_FILEIO_FUNCTIONS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_CONSOLE", "DONT_PROTECT_FILEIO_FUNCTIONS" }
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
