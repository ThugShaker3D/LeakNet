local prj = project("studiomdl")
	prj.build_folders = {"bin"}
	language "C++"
	kind "ConsoleApp"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("common"),
		"../common",
		src("public"),
		"../nvtristriplib",
		src("game_shared"),
	}
	libdirs { src("lib/common"), src("lib/public") }
--	ignoredefaultlibraries { "LIBCMT" }
	
	staticruntime "On"

	dependson {
		"nvtristriplib",
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"nvtristrip.lib",
		"tier0.lib",
		"vstdlib.lib",
		"winmm.lib",
	}

	files {
		"../common/cmdlib.cpp",
		"../common/mstristrip.cpp",
		"../common/scriplib.cpp",
		"collisionmodel.cpp",
		"hardwarematrixstate.cpp",
		"hardwarevertexcache.cpp",
		"matsys.cpp",
		"mrmsupport.cpp",
		"optimize.cpp",
		"perfstats.cpp",
		"simplify.cpp",
		"studiomdl.cpp",
		"unifylods.cpp",
		"v1support.cpp",
		"write.cpp",

		src("game_shared/bone_setup.cpp"),
		src("public/characterset.cpp"),
		src("public/collisionutils.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/physdll.cpp"),
		src("public/utlbuffer.cpp"),

		"../common/cmdlib.h",
		"../common/mstristrip.h",
		"../common/scriplib.h",
		"../nvtristriplib/nvtristrip.h",
		"collisionmodel.h",
		"filebuffer.h",
		"hardwarematrixstate.h",
		"hardwarevertexcache.h",
		"matsys.h",
		"perfstats.h",
		"studiomdl.h",

		src("common/optimize.h"),
		src("game_shared/bone_setup.h"),
		src("public/amd3dx.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basehandle.h"),
		src("public/basetypes.h"),
		src("public/bspflags.h"),
		src("public/characterset.h"),
		src("public/cmodel.h"),
		src("public/collisionutils.h"),
		src("public/commonmacros.h"),
		src("public/const.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/gametrace.h"),
		src("public/ihandleentity.h"),
		src("public/interface.h"),
		src("public/istudiorender.h"),
		src("public/materialsystem/imaterial.h"),
		src("public/materialsystem/imaterialsystem.h"),
		src("public/materialsystem/imaterialvar.h"),
		src("public/materialsystem/imaterialsystem_config.h"),
		src("public/mathlib.h"),
		src("public/phyfile.h"),
		src("public/physdll.h"),
		src("public/protected_things.h"),
		src("public/string_t.h"),
		src("public/studio.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/tier0/vprof.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vcollide.h"),
		src("public/vcollide_parse.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vphysics/constraints.h"),
		src("public/vphysics_interface.h"),
		src("public/vstdlib/random.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
		ignoredefaultlibraries { "LIBCMT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
		ignoredefaultlibraries { "libcd" }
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
