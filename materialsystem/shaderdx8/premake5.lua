local prj = project("shaderdx8")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
--	targetname "%{prj.name}"
	targetname "shaderapidx9"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { "$(WindowsSDK_IncludePath)", src("common"), src("public"), src("dx9sdk/include"), "../" }
	libdirs { src("lib/common"), src("lib/public"), src("dx9sdk/lib") }
	staticruntime "On"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x2A000000", "/FIXED" }
	filter {}

	dependson {
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"d3d9.lib",
		"d3dx9.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"cmaterialsystemstats.cpp",
		"colorformatdx8.cpp",
		"meshdx8.cpp",
		"recording.cpp",
		"shaderapidx8.cpp",
		"shadershadowdx8.cpp",
		"texturedx8.cpp",
		"transitiontable.cpp",
		"vertexdecl.cpp",
		"vertexshaderdx8.cpp",

		src("dx8sdk/include/d3dx8math.inl"),
		src("dx9sdk/include/d3dx9math.inl"),

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/mathlib.cpp"),
		src("public/mempool.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		"cmaterialsystemstats.h",
		"colorformatdx8.h",
		"dynamicib.h",
		"dynamicvb.h",
		"imeshdx8.h",
		"locald3dtypes.h",
		"recording.h",
		"shaderapidx8.h",
		"shaderapidx8_global.h",
		"shadershadowdx8.h",
		"stubd3ddevice.h",
		"texturedx8.h",
		"transitiontable.h",
		"vertexdecl.h",
		"vertexshaderdx8.h",

		src("dx8sdk/include/d3d8.h"),
		src("dx8sdk/include/d3d8caps.h"),
		src("dx8sdk/include/d3d8types.h"),
		src("dx8sdk/include/d3dx8.h"),
		src("dx8sdk/include/d3dx8core.h"),
		src("dx8sdk/include/d3dx8effect.h"),
		src("dx8sdk/include/d3dx8math.h"),
		src("dx8sdk/include/d3dx8mesh.h"),
		src("dx8sdk/include/d3dx8shape.h"),
		src("dx8sdk/include/d3dx8tex.h"),
		src("dx8sdk/include/d3d9.h"),
		src("dx8sdk/include/d3d9caps.h"),
		src("dx8sdk/include/d3d9types.h"),
		src("dx8sdk/include/d3dx9.h"),
		src("dx8sdk/include/d3dx9anim.h"),
		src("dx8sdk/include/d3dx9core.h"),
		src("dx8sdk/include/d3dx9effect.h"),
		src("dx8sdk/include/d3dx9math.h"),
		src("dx8sdk/include/d3dx9mesh.h"),
		src("dx8sdk/include/d3dx9shader.h"),
		src("dx8sdk/include/d3dx9shape.h"),
		src("dx8sdk/include/d3dx9tex.h"),
		src("utils/scenemanager/workspace.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "SHADERAPIDX9", "IMAGE_LOADER_NO_DXTC", "WIN32", "SHADER_DLL_EXPORT", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "SHADERAPIDX9", "IMAGE_LOADER_NO_DXTC", "WIN32", "SHADER_DLL_EXPORT", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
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
