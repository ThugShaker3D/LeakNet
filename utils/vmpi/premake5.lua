project "vmpi"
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
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. src2("lib/vmpi") .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. src2("lib/vmpi") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		src("lib/vmpi") .. "/%{prj.targetname}.lib",
		src("lib/vmpi") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
