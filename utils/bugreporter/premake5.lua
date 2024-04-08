local prj = project("bugreporter")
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
		src("public"),
	}
	libdirs { src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"expdlln.lib",
		"tier0.lib",
		"trktooln.lib",
		"vstdlib.lib",
	}

	files {
		"bugreporter.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		"trktool.h",

		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/bugreporter/bugreporter.h"),
		src("public/characterset.h"),
		src("public/color.h"),
		src("public/commonmacros.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/interface.h"),
		src("public/keyvalues.h"),
		src("public/protected_things.h"),
		src("public/string_t.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/mem.h"),
		src("public/tier0/memdbgoff.h"),
		src("public/tier0/memdbgon.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utldict.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vstdlib/ikeyvaluessystem.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "WIN32", "_DEBUG", "_WINDOWS", "_USRDLL", "BUGREPORTER_EXPORTS" }
	filter {}

	filter "configurations:Release"
		defines { "WIN32", "NDEBUG", "_WINDOWS", "_USRDLL", "BUGREPORTER_EXPORTS" }
		linkoptions { "/SAFESEH:NO" }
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
