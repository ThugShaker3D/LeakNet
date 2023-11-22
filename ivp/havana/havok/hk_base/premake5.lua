project "hk_base"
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
