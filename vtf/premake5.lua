project "vtf"
	language "C++"
	kind "StaticLib"
	targetname "%{prj.name}"
	targetdir "%{cfg.buildcfg}"
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	-- Link a static library instead of adding it to the project
	links {
		"s3tc.lib"
	}

	files {
		"vtf.cpp",

		src("public/imageloader.cpp"),

		src("public/vtf/**.h"),

	--	src("lib/public/tier0.lib"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.lib " .. src2("lib/public") .. "%{prj.targetname}.lib",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
		src("lib/public") .. "/%{prj.targetname}.lib",
	}

	buildinputs {
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.dll",
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.pdb",
		"%{prj.location}/%{cfg.buildcfg}/%{prj.targetname}.lib",
	}
