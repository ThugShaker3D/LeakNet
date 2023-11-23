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
		"../../havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/constraint.cpp",
		"../../havana/havok/hk_physics/constraint/fixed/fixed_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.cpp",
		"../../havana/havok/hk_physics/constraint/hinge/hinge_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/pulley/pulley_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.cpp",
		"../../havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.cpp",
		"../../havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.cpp",
		"../../ivp_physics/hk_physics/constraint/local_constraint_system/local_constraint_system.cpp",
		"../../ivp_physics/hk_physics/core/rigid_body_core.cpp",
		"../../ivp_physics/hk_physics/effector/rigid_body_binary_effector.cpp",

		"../../havana/havok/hk_physics/constraint/ball_socket/ball_socket_bp.h",
		"../../havana/havok/hk_physics/constraint/ball_socket/ball_socket_constraint.h",
		"../../havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint.h",
		"../../havana/havok/hk_physics/constraint/breakable_constraint/breakable_constraint_bp.h",
		"../../havana/havok/hk_physics/constraint/constraint.h",
		"../../havana/havok/hk_physics/constraint/constraint_bp.h",
		"../../havana/havok/hk_physics/constraint/constraint_limit.h",
		"../../havana/havok/hk_physics/constraint/fixed/fixed_bp.h",
		"../../havana/havok/hk_physics/constraint/fixed/fixed_constraint.h",
		"../../havana/havok/hk_physics/constraint/hinge/hinge_bp.h",
		"../../havana/havok/hk_physics/constraint/hinge/hinge_bp_builder.h",
		"../../havana/havok/hk_physics/constraint/hinge/hinge_constraint.h",
		"../../havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_bp.h",
		"../../havana/havok/hk_physics/constraint/limited_ball_socket/limited_ball_socket_constraint.h",
		"../../havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.h",
		"../../havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system_bp.h",
		"../../havana/havok/hk_physics/constraint/prismatic/prismatic_bp.h",
		"../../havana/havok/hk_physics/constraint/prismatic/prismatic_constraint.h",
		"../../havana/havok/hk_physics/constraint/pulley/pulley_bp.h",
		"../../havana/havok/hk_physics/constraint/pulley/pulley_constraint.h",
		"../../havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint.h",
		"../../havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp.h",
		"../../havana/havok/hk_physics/constraint/ragdoll/ragdoll_constraint_bp_builder.h",
		"../../havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_bp.h",
		"../../havana/havok/hk_physics/constraint/stiff_spring/stiff_spring_constraint.h",
		"../../havana/havok/hk_physics/constraint/util/constraint_limit_util.h",
		"../../havana/havok/hk_physics/core/vm_query_builder/mass_relative_vector3.h",
		"../../havana/havok/hk_physics/core/vm_query_builder/vm_query_builder.h",
		"../../ivp_physics/hk_physics/constraint/local_constraint_system/local_constraint_system.h",
		"../../ivp_physics/hk_physics/physics.h",
		"../../ivp_physics/hk_physics/simunit/psi_info.h",

		"../../havana/havok/hk_physics/constraint/local_constraint_system/local_constraint_system.inl",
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



project "ivp_compactbuilder_lib"
	language "C++"
	kind "StaticLib"
--	targetname "%{prj.name}"
	targetname "ivp_compactbuilder"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("ivp/ivp_surface_manager"), src("ivp/ivp_physics"), src("ivp/ivp_compact_builder"), src("ivp/ivp_utility"), src("ivp/ivp_collision") }

	staticruntime "On"

	files {
		"../../ivp_compact_builder/3dsimport_co.cxx",
		"../../ivp_compact_builder/geompack_cutfac.cxx",
		"../../ivp_compact_builder/geompack_cvdec3.cxx",
		"../../ivp_compact_builder/geompack_drdec3.cxx",
		"../../ivp_compact_builder/geompack_dsphdc.cxx",
		"../../ivp_compact_builder/geompack_edght.cxx",
		"../../ivp_compact_builder/geompack_initcb.cxx",
		"../../ivp_compact_builder/geompack_insed3.cxx",
		"../../ivp_compact_builder/geompack_insfac.cxx",
		"../../ivp_compact_builder/geompack_insvr3.cxx",
		"../../ivp_compact_builder/geompack_prime.cxx",
		"../../ivp_compact_builder/geompack_ptpolg.cxx",
		"../../ivp_compact_builder/geompack_resedg.cxx",
		"../../ivp_compact_builder/ivp_compact_ledge_gen.cxx",
		"../../ivp_compact_builder/ivp_compact_modify.cxx",
		"../../ivp_compact_builder/ivp_compact_recursive.cxx",
		"../../ivp_compact_builder/ivp_convex_decompositor.cxx",
		"../../ivp_compact_builder/ivp_halfspacesoup.cxx",
		"../../ivp_compact_builder/ivp_i_fpoint_vhash.cxx",
		"../../ivp_compact_builder/ivp_i_point_vhash.cxx",
		"../../ivp_compact_builder/ivp_object_polygon_tetra.cxx",
		"../../ivp_compact_builder/ivp_rot_inertia_solver.cxx",
		"../../ivp_compact_builder/ivp_surbuild_halfspacesoup.cxx",
		"../../ivp_compact_builder/ivp_surbuild_ledge_soup.cxx",
		"../../ivp_compact_builder/ivp_surbuild_pointsoup.cxx",
		"../../ivp_compact_builder/ivp_surbuild_polygon_convex.cxx",
		"../../ivp_compact_builder/ivp_surbuild_polyhdrn_cncv.cxx",
		"../../ivp_compact_builder/ivp_surbuild_q12.cxx",
		"../../ivp_compact_builder/ivp_templates_intern.cxx",
		"../../ivp_compact_builder/ivp_tetra_intrude.cxx",
		"../../ivp_compact_builder/ivv_cluster_min_hash.cxx",
		"../../ivp_compact_builder/qhull.cxx",
		"../../ivp_compact_builder/qhull_geom.cxx",
		"../../ivp_compact_builder/qhull_geom2.cxx",
		"../../ivp_compact_builder/qhull_global.cxx",
		"../../ivp_compact_builder/qhull_io.cxx",
		"../../ivp_compact_builder/qhull_mem.cxx",
		"../../ivp_compact_builder/qhull_merge.cxx",
		"../../ivp_compact_builder/qhull_poly.cxx",
		"../../ivp_compact_builder/qhull_poly2.cxx",
		"../../ivp_compact_builder/qhull_qset.cxx",
		"../../ivp_compact_builder/qhull_stat.cxx",
		"../../ivp_compact_builder/qhull_user.cxx",

		"../../ivp_compact_builder/3dsimport_load.hxx",
		"../../ivp_compact_builder/geompack.hxx",
		"../../ivp_compact_builder/ivp_compact_ledge_gen.hxx",
		"../../ivp_compact_builder/ivp_compact_modify.hxx",
		"../../ivp_compact_builder/ivp_compact_recursive.hxx",
		"../../ivp_compact_builder/ivp_convex_decompositor.hxx",
		"../../ivp_compact_builder/ivp_halfspacesoup.hxx",
		"../../ivp_compact_builder/ivp_i_fpoint_vhash.hxx",
		"../../ivp_compact_builder/ivp_i_point_vhash.hxx",
		"../../ivp_compact_builder/ivp_object_polygon_tetra.hxx",
		"../../ivp_compact_builder/ivp_rot_inertia_solver.hxx",
		"../../ivp_compact_builder/ivp_surbuild_3ds.hxx",
		"../../ivp_compact_builder/ivp_surbuild_halfspacesoup.hxx",
		"../../ivp_compact_builder/ivp_surbuild_ledge_soup.hxx",
		"../../ivp_compact_builder/ivp_surbuild_pointsoup.hxx",
		"../../ivp_compact_builder/ivp_surbuild_pointsoup.hxx",
		"../../ivp_compact_builder/ivp_surbuild_polygon_convex.hxx",
		"../../ivp_compact_builder/ivp_surbuild_polyhdrn_cncv.hxx",
		"../../ivp_compact_builder/ivp_surbuild_q12.hxx",
		"../../ivp_compact_builder/ivp_templates_intern.hxx",
		"../../ivp_compact_builder/ivp_tetra_intrude.hxx",
		"../../ivp_compact_builder/ivp_triangle_gen.hxx",
		"../../ivp_compact_builder/ivv_cluster_min_hash.hxx",
		"../../ivp_compact_builder/qhull.hxx",
		"../../ivp_compact_builder/qhull_a.hxx",
		"../../ivp_compact_builder/qhull_geom.hxx",
		"../../ivp_compact_builder/qhull_io.hxx",
		"../../ivp_compact_builder/qhull_mem.hxx",
		"../../ivp_compact_builder/qhull_merge.hxx",
		"../../ivp_compact_builder/qhull_poly.hxx",
		"../../ivp_compact_builder/qhull_qset.hxx",
		"../../ivp_compact_builder/qhull_stat.hxx",
		"../../ivp_compact_builder/qhull_user.hxx",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "_LIB", "WIN32", "IVP_VERSION_SDK", "HAVOK_MOPP" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_LIB", "IVP_VERSION_SDK", "HAVOK_MOPP" }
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
