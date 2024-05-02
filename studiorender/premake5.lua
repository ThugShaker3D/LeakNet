local prj = project("studiorender")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x2C000000", "/FIXED" }
	filter {}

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
		"cstudiorender.cpp",
		"flexrenderdata.cpp",
		"r_studio.cpp",
		"r_studiodecal.cpp",
		"r_studiodraw.cpp",
		"r_studioflex.cpp",
		"r_studiolight.cpp",
		"studiostats.cpp",

		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/vmatrix.cpp"),
	
		"cstudiorender.h",
		"flexrenderdata.h",
		"studiostats.h",

		src("common/optimize.h"),
		src("public/amd3dx.h"),
		src("public/basetypes.h"),
		src("public/bspflags.h"),
		src("public/clientstats.h"),
		src("public/cmodel.h"),
		src("public/convar.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/istudiorender.h"),
		src("public/mathlib.h"),
		src("public/measure_section.h"),
		src("public/model_types.h"),
		src("public/pixelwriter.h"),
		src("public/s3_intrf.h"),
		src("public/studio.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlvector.h"),
		src("public/vcollide.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "WIN32", "fopen=dont_use_fopen", "IMAGE_LOADER_NO_DXTC", "_USRDLL", "STUDIORENDER_EXPORTS", "_WINDOWS", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "IMAGE_LOADER_NO_DXTC", "_USRDLL", "STUDIORENDER_EXPORTS", "_WINDOWS", "PROTECTED_THINGS_ENABLE" }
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
