local prj = project("launcher_main")
	prj.build_folders = {"."}
	language "C++"
	kind "WindowedApp" -- StaticLib, ConsoleApp, WindowedApp
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

	-- Added in rewrite 2f1c9faba9decd68b17263aad565e995df8f7740
	largeaddressaware "on"

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("common"),
		src("public"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

--	entrypoint "mainCRTStartup"

	-- Link a static library instead of adding it to the project
	links {
		"user32.lib",
	}

	files {
		"main.cpp",

		"launcher_main.rc",
		src("launcher/res/launcher.ico"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "fopen=dont_use_fopen" }
	--	linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- Executables
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "hl2.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "hl2.pdb",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "tf2.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "tf2.pdb",
	}

	buildoutputs {
		-- Executables
		buildpath(prj.build_folders[1]) .. "/hl2.exe",
		buildpath(prj.build_folders[1]) .. "/hl2.pdb",
		buildpath(prj.build_folders[1]) .. "/tf2.exe",
		buildpath(prj.build_folders[1]) .. "/tf2.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
