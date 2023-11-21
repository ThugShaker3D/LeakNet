project "vgui_controls"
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
