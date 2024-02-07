local prj = project("hk_math")
	prj.build_folders = {"lib/common"}
	language "C++"
	kind "StaticLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { "../" }

	staticruntime "On"

	files {
		"densematrix.cpp",
		"densematrix_util.cpp",
		"eulerangles.cpp",
		"gauss_elimination/gauss_elimination.cpp",
		"incr_lu/incr_lu.cpp",
		"lcp/lcp_solver.cpp",
		"math.cpp",
		"matrix3.cpp",
		"odesolve.cpp",
		"plane.cpp",
		"quaternion/quaternion.cpp",
		"quaternion/quaternion_util.cpp",
		"rotation.cpp",
		"spatial_matrix.cpp",
		"spatial_vector.cpp",
		"transform.cpp",
		"vector3/vector3.cpp",
		"vector3/vector3_util.cpp",

		"densematrix.h",
		"densematrix_util.h",
		"dense_vector.h",
		"eulerangles.h",
		"gauss_elimination/gauss_elimination.h",
		"incr_lu/incr_lu.h",
		"interval.h",
		"lcp/lcp_solver.h",
		"math.h",
		"matrix3.h",
		"matrix/matrix_inverter.h",
		"odesolve.h",
		"plane.h",
		"qtransform.h",
		"quaternion/quaternion.h",
		"quaternion/quaternion_util.h",
		"ray.h",
		"rotation.h",
		"spatial_matrix.h",
		"spatial_vector.h",
		"transform.h",
		"types.h",
		"vecmath.h",
		"vector3/vector3.h",
		"vector3/vector3_util.h",
		"vector4.h",
		"vector_fpu/vector_fpu.h",

		"densematrix.inl",
		"densematrix_util.inl",
		"dense_vector.inl",
		"math.inl",
		"matrix3.inl",
		"plane.inl",
		"qtransform.inl",
		"quaternion/quaternion.inl",
		"ray.inl",
		"rotation.inl",
		"spatial_matrix.inl",
		"spatial_vector.inl",
		"transform.inl",
		"vector3/vector3.inl",
		"vector3/vector3_util.inl",
		"vector4.inl",
		"vector_fpu/vector_fpu.inl",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "_WINDOWS", "WIN32", "HK_DEBUG" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS" }
	filter {}

	buildcommands {
		-- Copy static lib from project folder to build folder
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
		-- Symlink a library to src_main's lib folder
		"if not exist " .. path.translate(src2(prj.build_folders[1])) .. " {MKDIR} " .. path.translate(src2(prj.build_folders[1])),
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.lib " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.lib",
		"if exist " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb {DELETE} " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
		"mklink " .. path.translate(src2(prj.build_folders[1])) .. "%{prj.targetname}.pdb " .. path.translate(buildpath2(prj.build_folders[1])) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.lib",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
