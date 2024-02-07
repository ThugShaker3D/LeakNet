local prj = project("vstdlib")
	prj.build_folders = {"bin", "lib/public"}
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

	dependson {
		"tier0"
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib"
	}

	files {
		"commandline.cpp",
		"KeyValuesSystem.cpp",
		"random.cpp",
		"strtools.cpp",

		src("public/mempool.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlsymbol.cpp"),

		src("public/vstdlib/**.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "VSTDLIB_DLL_EXPORT" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",

		-- Copy static lib from project folder to build folder
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.lib " .. buildpath2(prj.build_folders[2]) .. "%{prj.targetname}.lib",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[2]) .. "%{prj.targetname}.pdb",
		-- Symlink a library to src_main's lib folder
		"if not exist " .. path.translate(src2(prj.build_folders[2])) .. " {MKDIR} " .. path.translate(src2(prj.build_folders[2])),
		"if exist " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.lib {DELETE} " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.lib",
		"mklink " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.lib " .. path.translate(buildpath2(prj.build_folders[2])) .. "%{prj.targetname}.lib",
		"if exist " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.pdb {DELETE} " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.pdb",
		"mklink " .. path.translate(src2(prj.build_folders[2])) .. "%{prj.targetname}.pdb " .. path.translate(buildpath2(prj.build_folders[2])) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.dll",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",

		buildpath(prj.build_folders[2]) .. "/%{prj.targetname}.lib",
		buildpath(prj.build_folders[2]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.lib",
	}
