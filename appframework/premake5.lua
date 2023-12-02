project "appframework"
	language "C++"
	kind "StaticLib"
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

	files {
		"appsystemgroup.cpp",
		"winapp.cpp",

		src("public/interface.cpp"),
		src("public/utlsymbol.cpp"),
	
		"appsystemgroup.h",

		src("public/appframework/**.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. src2("lib/public") .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. src2("lib/public") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		src("lib/public") .. "/%{prj.targetname}.lib",
		src("lib/public") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
