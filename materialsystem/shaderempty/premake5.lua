project "shaderempty"
	language "C++"
	kind "SharedLib"
--	targetname "%{prj.name}"
	targetname "shaderapiempty"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public"), "../" }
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
		"shaderapiempty.cpp",

		src("public/interface.cpp"),

		src("public/tier0/platform.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "SHADER_DLL_EXPORT", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "SHADER_DLL_EXPORT", "PROTECTED_THINGS_ENABLE" }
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
