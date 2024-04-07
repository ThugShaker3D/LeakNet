local prj = project("bsppack")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp, WindowedApp
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"../common",
		src("public"),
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
		"../common/bsplib.cpp",
		"../common/cmdlib.cpp",
		"../common/scriplib.cpp",
		"bsppack.cpp",

		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/characterset.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/ibsppack.h"),
		src("public/interface.h"),
		src("public/utlbuffer.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN_ERROR", "_WINDOWS", "_USRDLL", "BSPPACK_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN_ERROR", "_WINDOWS", "_USRDLL", "BSPPACK_EXPORTS" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Dynamic libs
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		-- Dynamic libs
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
