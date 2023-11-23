project "havana_constraints"
	language "C++"
	kind "StaticLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("ivp/ivp_collision"), src("ivp/ivp_controller"), src("ivp/ivp_physics"), src("ivp/ivp_surface_manager"), src("ivp/ivp_utility"), src("ivp/havana/havok") }

	staticruntime "On"

	files {
		src("ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/fixed/fixed_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/hinge/hinge_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/pulley/pulley_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.cpp"),
		src("ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.cpp"),
		src("ivp/ivp_physics/hk_physics/constraint/local_constraint_system/local_constraint_system.cpp"),
		src("ivp/ivp_physics/hk_physics/core/rigid_body_core.cpp"),
		src("ivp/ivp_physics/hk_physics/effector/rigid_body_binary_effector.cpp"),

		src("ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/constraint_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/constraint_limit.h"),
		src("ivp/havana/havok/hk_physics/constraint/fixed/fixed_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/fixed/fixed_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.h"),
		src("ivp/havana/havok/hk_physics/constraint/hinge/hinge_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.h"),
		src("ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/pulley/pulley_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/pulley/pulley_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.h"),
		src("ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_bp.h"),
		src("ivp/havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.h"),
		src("ivp/havana/havok/hk_physics/constraint/util/constraint_limit_util.h"),
		src("ivp/havana/havok/hk_physics/core/vm_query_builder/mass_relative_vector3.h"),
		src("ivp/havana/havok/hk_physics/core/vm_query_builder/vm_query_builder.h"),
		src("ivp/ivp_physics/hk_physics/constraint/local_constraint_system/local_constraint_system.h"),
		src("ivp/ivp_physics/hk_physics/physics.h"),
		src("ivp/ivp_physics/hk_physics/simunit/psi_info.h"),

		src("ivp/havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.inl"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "_WINDOWS", "WIN32", "IVP_VERSION_SDK", "HAVANA_CONSTRAINTS" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS", "IVP_VERSION_SDK", "HAVANA_CONSTRAINTS" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. src2("lib/common") .. "%{prj.targetname}.pdb",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. src2("lib/common") .. "%{prj.targetname}.lib",
	}

	buildoutputs {
		src("lib/common") .. "/%{prj.targetname}.pdb",
		src("lib/common") .. "/%{prj.targetname}.lib",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
