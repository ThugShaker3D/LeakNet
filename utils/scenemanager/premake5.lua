local prj = project("scenemanager")
	prj.build_folders = {"bin"}
	language "C++"
	kind "WindowedApp" -- StaticLib, ConsoleApp, WindowedApp
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"./",
		"../common",
		src("public"),
		src("common"),
		"../mxtk/include",
		src("game_shared"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

	entrypoint "mainCRTStartup"

	dependson {
		"mxtoolkitwin32",
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"Winmm.lib",
		"Msimg32.lib",
		"comctl32.lib",
		"mxtk.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"../common/scriplib.cpp",
		"basedialogparams.cpp",
		"cbase.cpp",
		"drawhelper.cpp",
		"fileloaderthread.cpp",
		"inputproperties.cpp",
		"itreeitem.cpp",
		"multiplerequest.cpp",
		"project.cpp",
		"riff.cpp",
		"scene.cpp",
		"scenemanager.cpp",
		"scenemanager_tools.cpp",
		"snd_audio_source.cpp",
		"snd_wave_mixer.cpp",
		"snd_wave_mixer_adpcm.cpp",
		"snd_wave_source.cpp",
		"sound.cpp",
		"soundbrowser.cpp",
		"soundentry.cpp",
		"soundproperties.cpp",
		"soundproperties_multiple.cpp",
		"statuswindow.cpp",
		"tabwindow.cpp",
		"vcdfile.cpp",
		"vssproperties.cpp",
		"wavebrowser.cpp",
		"wavefile.cpp",
		"waveproperties.cpp",
		"workspace.cpp",
		"workspacebrowser.cpp",
		"workspacemanager.cpp",

		src("game_shared/choreoactor.cpp"),
		src("game_shared/choreochannel.cpp"),
		src("game_shared/choreoevent.cpp"),
		src("game_shared/choreoscene.cpp"),
		src("game_shared/interval.cpp"),
		src("game_shared/soundemittersystembase.cpp"),
		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/mathlib.cpp"),
		src("public/mempool.cpp"),
		src("public/sentence.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		"audiowaveoutput.h",
		"basedialogparams.h",
		"cbase.h",
		"drawhelper.h",
		"ifileloader.h",
		"inputproperties.h",
		"iscenemanagersound.h",
		"itreeitem.h",
		"multiplerequest.h",
		"project.h",
		"resource.h",
		"riff.h",
		"scene.h",
		"scenemanager_tools.h",
		"snd_audio_source.h",
		"snd_wave_mixer.h",
		"snd_wave_mixer_adpcm.h",
		"snd_wave_mixer_private.h",
		"snd_wave_source.h",
		"sound.h",
		"soundbrowser.h",
		"soundentry.h",
		"soundproperties.h",
		"soundproperties_multiple.h",
		"statuswindow.h",
		"tabwindow.h",
		"vcdfile.h",
		"vssproperties.h",
		"wavebrowser.h",
		"wavefile.h",
		"waveproperties.h",
		"workspace.h",
		"workspacebrowser.h",
		"workspacemanager.h",
		
		src("public/datamap.h"),
	
		"ico00001.ico",
		"ico00002.ico",
		"ico00003.ico",
		"ico00004.ico",
		"ico00005.ico",
		"ico00006.ico",
		"ico00007.ico",
		"icon1.ico",
		"project1.ico",
		"vcdl.ico",
		"wavl.ico",
		"workspac.ico",

		"scenemanager.rc",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN32", "_WINDOWS", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS", "PROTECTED_THINGS_DISABLE" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.exe",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
