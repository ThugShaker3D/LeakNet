project "vstdlib"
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
		"tier0"
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib"
	}

	files {
		"commandline.cpp",
		"KeyValuesSystem.cpp",
		"random.cpp",
		"strtools.cpp",

		src("public/mempool.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/vstdlib/**.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. src2("lib/public") .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. src2("lib/public") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
		src("lib/public") .. "/%{prj.targetname}.lib",
		src("lib/public") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
