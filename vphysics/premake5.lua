local prj = project("vphysics")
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

	includedirs {
		src("ivp/ivp_intern"),
		src("ivp/ivp_collision"),
		src("ivp/ivp_physics"),
		src("ivp/ivp_surface_manager"),
		src("ivp/ivp_utility"),
		src("ivp/ivp_controller"),
		src("ivp/ivp_compact_builder"),
		src("ivp/havana/havok"),
		src("ivp/havana"),
		src("public"),
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "LIBC", "libcp" }
	staticruntime "On"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x26000000", "/FIXED" }
	filter {}

	dependson {
		"havana_constraints",
		"hk_base",
		"hk_math",
		"ivp_compactbuilder_lib",
		"ivp_physics_lib",
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"havana_constraints.lib",
		"havok_mopp.lib",
		"hk_base.lib",
		"hk_math.lib",
		"ivp_compactbuilder.lib",
		"ivp_physics.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"convert.cpp",
		"main.cpp",
		"physics_airboat.cpp",
		"physics_collide.cpp",
		"physics_constraint.cpp",
		"physics_controller_raycast_vehicle.cpp",
		"physics_environment.cpp",
		"physics_fluid.cpp",
		"physics_material.cpp",
		"physics_motioncontroller.cpp",
		"physics_object.cpp",
		"physics_shadow.cpp",
		"physics_spring.cpp",
		"physics_vehicle.cpp",
		"trace.cpp",
		"vcollide_parse.cpp",
		"vphysics_saverestore.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlsymbol.cpp"),

		"convert.h",
		"linear_solver.h",
		"physics_airboat.h",
		"physics_constraint.h",
		"physics_controller_raycast_vehicle.h",
		"physics_environment.h",
		"physics_fluid.h",
		"physics_material.h",
		"physics_motioncontroller.h",
		"physics_object.h",
		"physics_shadow.h",
		"physics_spring.h",
		"physics_trace.h",
		"physics_vehicle.h",
		"vcollide_parse_private.h",
		"vphysics_internal.h",
		"vphysics_saverestore.h",

		src("public/datamap.h"),
		src("public/filesystem_helpers.h"),
		src("public/vcollide.h"),
		src("public/vcollide_parse.h"),
		src("public/vphysics/vehicles.h"),
		src("public/vphysics_interface.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "WIN32", "_USRDLL", "VPHYSICS_EXPORTS", "ENABLE_IVP_MOPP", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "_WINDOWS", "HAVANA_CONSTRAINTS", "HAVOK_MOPP" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_USRDLL", "VPHYSICS_EXPORTS", "ENABLE_IVP_MOPP", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "_WINDOWS", "HAVANA_CONSTRAINTS", "HAVOK_MOPP" }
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
