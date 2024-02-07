local prj = project("vgui_surfacelib")
	prj.build_folders = {"lib/public"}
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
		-- Copy static lib from project folder to build folder
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
		-- Symlink a library to src_main's lib folder
		"if not exist " .. path.translate(src2(prj.build_folders[1])) .. " {MKDIR} " .. path.translate(src2(prj.build_folders[1])),
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.lib",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
