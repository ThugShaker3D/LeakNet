project "shaderlib"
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
		"baseshader.cpp",
		"shaderdll.cpp",
		"shaderlib_cvar.cpp",

		src("public/convar.cpp"),
		src("public/interface.cpp"),

		src("public/shaderlib/**.h"),

		"shaderdll_global.h",
		"shaderdll_cvar.h",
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
