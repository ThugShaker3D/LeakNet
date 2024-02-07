local prj = project("vmpi")
	prj.build_folders = {"lib/vmpi"}
	language "C++"
	kind "StaticLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("public"),
		"../common",
		"zlib",
	}
--	ignoredefaultlibraries { "LIBCMT", "libcd" }
	staticruntime "On"

	-- Link a static library instead of adding it to the project
	links {
		"zlib.lib",
	}

	files {
		"iphelpers.cpp",
		"loopback_channel.cpp",
		"messbuf.cpp",
		"threadedtcpsocket.cpp",
		"threadedtcpsocketemu.cpp",
		"threadhelpers.cpp",
		"vmpi.cpp",
		"vmpi_filesystem.cpp",

		src("public/bitbuf.cpp"),
		src("public/filesystem_tools.cpp"),
	
		"ichannel.h",
		"iphelpers.h",
		"ithreadedtcpsocket.h",
		"loopback_channel.h",
		"messbuf.h",
		"threadedtcpsocketemu.h",
		"threadhelpers.h",
		"vmpi.h",
		"vmpi_defs.h",
		"vmpi_filesystem.h",

		src("public/bitbuf.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN32", "_LIB", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_LIB", "PROTECTED_THINGS_DISABLE" }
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
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
