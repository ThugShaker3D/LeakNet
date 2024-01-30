local prj = project("phonemeextractor")
	prj.build_folders = {"bin/phonemeextractors"}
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
		"../hlfaceposer",
		src("public"),
		"../sapi51/include",
	}
	libdirs {
		"../sapi51/lib/i386",
		src("lib/public"),
	}
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"sapi.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"../hlfaceposer/phonemeconverter.cpp",
		"extractor_utils.cpp",
		"phonemeextractor.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/sentence.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),

		"../common/cmdlib.h",
		"../hlfaceposer/phonemeconverter.h",
		"../sapi51/include/sapi.h",
		"../sapi51/include/sapiddk.h",
		"../sapi51/include/spddkhlp.h",
		"../sapi51/include/spdebug.h",
		"../sapi51/include/sperror.h",
		"../sapi51/include/sphelper.h",
		"phonemeextractor.h",
		"talkback.h",

		src("public/amd3dx.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/characterset.h"),
		src("public/commonmacros.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/interface.h"),
		src("public/mathlib.h"),
		src("public/protected_things.h"),
		src("public/sentence.h"),
		src("public/string_t.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "PHONEMEEXTRACTOR_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "PHONEMEEXTRACTOR_EXPORTS" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



local prj = project("phonemeextractor_ims")
	prj.build_folders = {"bin/phonemeextractors"}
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
		"../hlfaceposer",
		src("public"),
		"../sapi51/include",
	}
	libdirs {
		"../sapi51/lib/i386",
		src("lib/public"),
	}
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"sapi.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"../hlfaceposer/phonemeconverter.cpp",
		"extractor_utils.cpp",
		"phonemeextractor_ims.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/sentence.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),

		"../common/cmdlib.h",
		"../hlfaceposer/phonemeconverter.h",
		"../sapi51/include/sapi.h",
		"../sapi51/include/sapiddk.h",
		"../sapi51/include/spddkhlp.h",
		"../sapi51/include/spdebug.h",
		"../sapi51/include/sperror.h",
		"../sapi51/include/sphelper.h",
		"phonemeextractor.h",
		"talkback.h",

		src("public/amd3dx.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/characterset.h"),
		src("public/commonmacros.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/interface.h"),
		src("public/mathlib.h"),
		src("public/protected_things.h"),
		src("public/sentence.h"),
		src("public/string_t.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "PHONEMEEXTRACTOR_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "PHONEMEEXTRACTOR_EXPORTS" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
