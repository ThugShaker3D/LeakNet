project "nvtristriplib"
	language "C++"
	kind "StaticLib"
--	targetname "%{prj.name}"
	targetname "nvtristrip"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	staticruntime "On"

	files {
		"nvtristrip.cpp",
		"nvtristripobjects.cpp",

		"nvtristrip.h",
		"nvtristripobjects.h",
		"vertexcache.h",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS" }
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
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
