local prj = project("hk_base")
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

--	pchheader "base.h"
--	pchsource "base_types.cpp"

	staticruntime "On"

	files {
		"array/array.cpp",
		"base_types.cpp",
		"console.cpp",
		"hash/hash.cpp",
		"id_server/id_server.cpp",
		"memory/memory.cpp",
		"memory/memory_util.cpp",
		"stopwatch/stopwatch.cpp",
		"string/string.cpp",

		"array/array.h",
		"array/pre_allocated_array.h",
		"base.h",
		"base_types.h",
		"hash/hash.h",
		"id_server/id_server.h",
		"memory/memory.h",
		"memory/memory_managed_virtual_class.h",
		"memory/memory_util.h",
		"stopwatch/stopwatch.h",
		"string/string.h",

		"array/array.inl",
		"hash/hash.inl",
		"id_server/id_server.inl",
		"memory/memory.inl",
		"stopwatch/stopwatch_qpt.inl",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "WIN32","_LIB" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32","_LIB" }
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
