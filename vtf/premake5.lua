project "vtf"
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
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. src2("lib/public") .. "%{prj.targetname}.pdb",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. src2("lib/public") .. "%{prj.targetname}.lib",
	}

	buildoutputs {
		src("lib/public") .. "/%{prj.targetname}.pdb",
		src("lib/public") .. "/%{prj.targetname}.lib",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
