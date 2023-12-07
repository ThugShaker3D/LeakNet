local prj = project("miles")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
--	targetname "%{prj.name}"
	targetname "vaudio_miles"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"../frame_encoder",
		src("public"),
		"../../",
		src("common"),
		src("engine/move"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBCMT", "libcd" } -- VXP: NOTE: Seems like Debug compiles just fine without it
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"mss32.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"../frame_encoder/voice_codec_frame.cpp",
		"milesbase.cpp",
		"mp3_miles.cpp",
		"voice_codec_miles.cpp",

		src("public/interface.cpp"),
		src("public/tier0/memoverride.cpp"),
	
		"milesbase.h",

		src("common/miles/mss.h"),
		src("public/interface.h"),
		src("public/vaudio/ivaudio.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN32", "_WINDOWS", "_USRDLL", "MILES_EXPORTS", "WINDOWS_IGNORE_PACKING_MISMATCH" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS", "_USRDLL", "MILES_EXPORTS", "WINDOWS_IGNORE_PACKING_MISMATCH" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
