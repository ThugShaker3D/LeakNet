local prj = project("vgui_controls")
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

	includedirs { src("public"), src("common") }
	libdirs { src("lib/public") }
	staticruntime "On"

	dependson {
		"tier0",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
	}

	files {
		"**.cpp",
	
		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/keyvalues.cpp"),
		src("public/mempool.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/interface.h"),
		src("public/keyvalues.h"),
		src("public/mempool.h"),
		src("public/tier0/memdbgoff.h"),
		src("public/tier0/memdbgon.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlvector.h"),
		src("public/vgui_controls/**.h"),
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
