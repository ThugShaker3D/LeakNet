project "filesystem_stdio"
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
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
		"basefilesystem.cpp",
		"filesystem_stdio.cpp",

		src("public/characterset.cpp"),
		src("public/interface.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlsymbol.cpp"),
	
		"basefilesystem.h",

		src("public/basetypes.h"),
		src("public/bspfile.h"),
		src("public/bspflags.h"),
		src("public/bumpvects.h"),
		src("public/characterset.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/filesystem.h"),
		src("public/appframework/iappsystem.h"),
		src("public/interface.h"),
		src("public/mathlib.h"),
		src("public/plane.h"),
		src("public/tier0/platform.h"),
		src("public/vstdlib/strtools.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vstdlib/vstdlib.h.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "FILESYSTEM_STDIO_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "FILESYSTEM_STDIO_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "PROTECTED_THINGS_ENABLE" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



project "filesystem_steam"
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"steam.lib",
	}

	files {
		"basefilesystem.cpp",
		"filesystem_steam.cpp",

		src("public/characterset.cpp"),
		src("public/interface.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("common/steam.c"),
		src("public/utlsymbol.cpp"),
	
		"basefilesystem.h",

		src("public/basetypes.h"),
		src("public/bspfile.h"),
		src("public/bspflags.h"),
		src("public/bumpvects.h"),
		src("public/characterset.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/filesystem.h"),
		src("public/appframework/iappsystem.h"),
		src("public/interface.h"),
		src("public/mathlib.h"),
		src("public/plane.h"),
		src("public/tier0/platform.h"),
		src("common/steam.h"),
		src("common/steamcommon.h"),
		src("common/steamlib.h"),
		src("public/vstdlib/strtools.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vstdlib/vstdlib.h.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "FILESYSTEM_STDIO_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "FILESYSTEM_STDIO_EXPORTS", "DONT_PROTECT_FILEIO_FUNCTIONS", "PROTECTED_THINGS_ENABLE" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
