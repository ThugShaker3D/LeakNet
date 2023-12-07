local prj = project("vbsp")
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
		src("public"),
		"../common",
	--	"../vmpi",
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
		"vtf",
	}

	-- Link a static library instead of adding it to the project
	links {
		"ws2_32.lib",
		"winmm.lib",
		"tier0.lib",
		"vstdlib.lib",
		"vtf.lib",
	}

	files {
		"../common/bsplib.cpp",
		"../common/cmdlib.cpp",
		"../common/map_shared.cpp",
		"../common/mstristrip.cpp",
		"../common/pacifier.cpp",
		"../common/polylib.cpp",
		"../common/scriplib.cpp",
		"../common/threads.cpp",
		"../common/utilmatlib.cpp",
		"brushbsp.cpp",
		"csg.cpp",
		"cubemap.cpp",
		"detail.cpp",
		"detailobjects.cpp",
		"disp_ivp.cpp",
		"disp_lightmap_alpha.cpp",
		"disp_vbsp.cpp",
		"faces.cpp",
		"glfile.cpp",
		"ivp.cpp",
		"leakfile.cpp",
		"map.cpp",
		"materialpatch.cpp",
		"nodraw.cpp",
		"normals.cpp",
		"overlay.cpp",
		"portals.cpp",
		"prtfile.cpp",
		"staticprop.cpp",
		"textures.cpp",
		"tree.cpp",
		"vbsp.cpp",
		"writebsp.cpp",

		src("common/builddisp.cpp"),
		src("common/disp_common.cpp"),
		src("common/disp_powerinfo.cpp"),
		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/chunkfile.cpp"),
		src("public/collisionutils.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/interface.cpp"),
		src("public/keyvalues.cpp"),
		src("public/mathlib.cpp"),
		src("public/mempool.cpp"),
		src("public/physdll.cpp"),
		src("public/scratchpad3d.cpp"),
		src("public/tokenreader.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
		src("public/vmatrix.cpp"),

		"../common/bsplib.h",
		"../common/cmdlib.h",
		"../common/map_shared.h",
		"../common/mstristrip.h",
		"../common/pacifier.h",
		"../common/polylib.h",
		"../common/qfiles.h",
		"../common/scriplib.h",
		"../common/threads.h",
		"../common/utilmatlib.h",
		"../vmpi/vmpi.h",
		"detail.h",
		"disp_ivp.h",
		"disp_lightmap_alpha.h",
		"disp_vbsp.h",
		"faces.h",
		"ivp.h",
		"materialpatch.h",
		"vbsp.h",
		"writebsp.h",

		src("common/builddisp.h"),
		src("common/disp_common.h"),
		src("common/disp_powerinfo.h"),
		src("common/disp_vertindex.h"),
		src("public/amd3dx.h"),
		src("public/arraystack.h"),
		src("public/basetypes.h"),
		src("public/bspfile.h"),
		src("public/bspflags.h"),
		src("public/bsptreedata.h"),
		src("public/bumpvects.h"),
		src("public/chunkfile.h"),
		src("public/cmodel.h"),
		src("public/collisionutils.h"),
		src("public/commonmacros.h"),
		src("public/tier0/dbg.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/gamebspfile.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/icratchpad3d.h"),
		src("public/mathlib.h"),
		src("public/nmatrix.h"),
		src("public/ntree.h"),
		src("public/nvector.h"),
		src("public/phyfile.h"),
		src("public/physdll.h"),
		src("public/plane.h"),
		src("public/scratchpad3d.h"),
		src("public/studio.h"),
		src("public/tokenreader.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vcollide.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vmatrix.h"),
		src("public/vphysics_interface.h"),
		src("public/vplane.h"),
		src("public/wadtypes.h"),
		src("public/worldsize.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "DEBUG", "MACRO_MATHLIB", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "MACRO_MATHLIB", "_CONSOLE", "PROTECTED_THINGS_DISABLE" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		-- VXP: Copy libmysql.dll to the bin folder
		"{COPYFILE} %{prj.location}/../mysqlpp/mysql/lib/libmysql.dll " .. buildpath2(prj.build_folders[1]) .. "libmysql.dll",

		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/libmysql.dll",

		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.exe",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/../mysqlpp/mysql/lib/libmysql.dll",

		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
