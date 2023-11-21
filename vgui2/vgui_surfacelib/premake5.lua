project "vgui_surfacelib"
	language "C++"
	kind "StaticLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("public"), src("common"), "../include/" }
	staticruntime "On"

	files {
		"fontamalgam.cpp",
		"fontmanager.cpp",
		"win32font.cpp",
	
		src("public/utlbuffer.cpp"),

		src("common/vgui_surfacelib/**.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/tier0/dbg.h"),
		src("public/interface.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utlmemory.h"),
		src("public/utlvector.h"),
		src("public/vector2d.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_LIB" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_LIB" }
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
