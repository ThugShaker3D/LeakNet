local prj = project("materialsystem")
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
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

	filter "system:windows"
		linkoptions { "/DYNAMICBASE:NO", "/BASE:0x28000000", "/FIXED" }
	filter {}

	dependson {
		"tier0",
		"vstdlib",
		"shaderlib",
		"vtf",
	}

	-- Link a static library instead of adding it to the project
	links {
		"s3tc.lib",
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
		"vtf.lib",
	}

	files {
		"cmaterial.cpp",
		"cmaterialsystem.cpp",
		"cmaterialvar.cpp",
		"colorspace.cpp",
		"ctexture.cpp",
		"imagepacker.cpp",
		"materialsystem_global.cpp",
		"matrendertexture.cpp",
		"shadersystem.cpp",
		"texturemanager.cpp",
		"wireframe.cpp",

		src("public/characterset.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/mathlib.cpp"),
		src("public/mempool.cpp"),
		src("public/tgaloader.cpp"),
		src("public/tgawriter.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
		src("public/vmatrix.cpp"),

		"colorspace.h",
		"ihardwareconfiginternal.h",
		"imagepacker.h",
		"imaterialinternal.h",
		"imaterialsysteminternal.h",
		"ishaderutil.h",
		"itextureinternal.h",
		"materialsystem_global.h",
		"matrendertexture.h",
		"resource.h",
		"shaderapi.h",
		"shadersystem.h",
		"texturemanager.h",

		"materialsystem.rc",

		src("common/cstringhash.h"),
		src("common/materialsystem/ishadersystem.h"),
		src("public/amd3dx.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/bumpvects.h"),
		src("public/const.h"),
		src("public/convar.h"),
		src("public/crtmemdebug.h"),
		src("public/filesystem.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/keyvalues.h"),
		src("public/materialsystem/imaterial.h"),
		src("public/materialsystem/imaterialproxy.h"),
		src("public/materialsystem/imaterialproxyfactory.h"),
		src("public/materialsystem/imaterialsystem.h"),
		src("public/materialsystem/imaterialsystemhardwareconfig.h"),
		src("public/materialsystem/imaterialvar.h"),
		src("public/materialsystem/imesh.h"),
		src("public/materialsystem/ishader.h"),
		src("public/materialsystem/ishaderapi.h"),
		src("public/materialsystem/itexture.h"),
		src("public/materialsystem/materialsystem_config.h"),
		src("public/mathlib.h"),
		src("public/mempool.h"),
		src("public/pixelwriter.h"),
		src("public/s3_intrf.h"),
		src("public/tgaloader.h"),
		src("public/tgawriter.h"),
		src("public/utlbuffer.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vmatrix.h"),
		src("public/vplane.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
		src("public/vtf/vtf.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "WIN32","fopen=dont_use_fopen", "DEFINE_MATERIALSYSTEM_INTERFACE", "MATERIALSYSTEM_EXPORTS", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "WIN32","fopen=dont_use_fopen", "DEFINE_MATERIALSYSTEM_INTERFACE", "MATERIALSYSTEM_EXPORTS", "strncpy=use_Q_strncpy_instead", "_snprintf=use_Q_snprintf_instead", "PROTECTED_THINGS_ENABLE" }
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
