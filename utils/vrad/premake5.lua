local prj = project("vrad")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp
--	targetname "%{prj.name}"
	targetname "vrad_dll"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		"../common",
		src("public"),
		src("common"),
		"../vmpi",
		"../mysqlpp/mysql/include",
		"../mysqlpp/mysql/include/mysql",
	}
	libdirs { src("lib/common"), src("lib/public"), src("lib/vmpi") }
--	ignoredefaultlibraries { "libcpmtd", "LIBC" }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
		"vtf",
		"vmpi",
	}

	-- Link a static library instead of adding it to the project
	links {
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"vtf.lib",
		"vmpi.lib",
		"libmysql.lib", -- Instead of utils/vmpi/mysql/lib/opt/libmySQL.lib one
		"ws2_32.lib",
	--	"legacy_stdio_definitions.lib",
	}

	files {
		"../common/bsplib.cpp",
		"../common/cmdlib.cpp",
		"../common/map_shared.cpp",
		"../common/mpi_stats.cpp",
		"../common/mysqldatabase.cpp",
		"../common/pacifier.cpp",
		"../common/polylib.cpp",
		"../common/scriplib.cpp",
		"../common/threads.cpp",
		"../common/utilmatlib.cpp",
		"../common/vmpi_tools_shared.cpp",
		"../vmpi/mysql_wrapper.cpp",
		"../vmpi/vmpi_distribute_work.cpp",
		"disp_vrad.cpp",
		"incremental.cpp",
		"lightmap.cpp",
		"macro_texture.cpp",
		"mpivrad.cpp",
		"radial.cpp",
		"samplehash.cpp",
		"trace.cpp",
		"samplehash.cpp",
		"trace.cpp",
		"vismat.cpp",
		"vrad.cpp",
		"vraddetailprops.cpp",
		"vraddisps.cpp",
		"vraddll.cpp",
		"vradstaticprops.cpp",
		"vrad_dispcoll.cpp",

		src("common/builddisp.cpp"),
		src("common/dispcoll_common.cpp"),
		src("common/disp_common.cpp"),
		src("common/disp_powerinfo.cpp"),
		src("public/bitbuf.cpp"),
		src("public/bsptreedata.cpp"),
		src("public/bumpvects.cpp"),
		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/checksum_md5.cpp"),
		src("public/chunkfile.cpp"),
		src("public/collisionutils.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/physdll.cpp"),
		src("public/scratchpad3d.cpp"),
		src("public/scratchpadutils.cpp"),
		src("public/tgaloader.cpp"),
		src("public/tokenreader.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
		src("public/vmatrix.cpp"),

		"../common/bsplib.h",
		"../common/cmdlib.h",
		"../common/isqldbreplytarget.h",
		"../common/map_shared.h",
		"../common/messagemgr.h",
		"../common/mpi_stats.h",
		"../common/mysqldatabase.h",
		"../common/pacifier.h",
		"../common/polylib.h",
		"../common/scriplib.h",
		"../common/tcpsocket.h",
		"../common/threadhelpers.h",
		"../common/threads.h",
		"../common/utilmatlib.h",
		"../common/vmpi_tools_shared.h",
		"../vmpi/messbuf.h",
		"../vmpi/mysql_wrapper.h",
		"../vmpi/vmpi_defs.h",
		"../vmpi/vmpi_dispatch.h",
		"../vmpi/vmpi_distribute_work.h",
		"../vmpi/vmpi_filesystem.h",
		"disp_vrad.h",
		"iincremental.h",
		"incremental.h",
		"lightmap.h",
		"macro_texture.h",
		"mpivrad.h",
		"radial.h",
		"vismat.h",
		"vrad.h",
		"vraddll.h",
		"vrad_dispcoll.h",

		src("common/builddisp.h"),
		src("common/dispcoll_common.h"),
		src("common/disp_common.h"),
		src("common/disp_powerinfo.h"),
		src("common/disp_vertindex.h"),
		src("common/ivraddll.h"),
		src("common/optimize.h"),
		src("public/amd3dx.h"),
		src("public/anorms.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basetypes.h"),
		src("public/bitbuf.h"),
		src("public/bitvec.h"),
		src("public/bspfile.h"),
		src("public/bspflags.h"),
		src("public/bsptreedata.h"),
		src("public/bumpvects.h"),
		src("public/charactedset.h"),
		src("public/checksum_crc.h"),
		src("public/checksum_md5.h"),
		src("public/chunkfile.h"),
		src("public/cmodel.h"),
		src("public/collisionutils.h"),
		src("public/commonmacros.h"),
		src("public/tier0/dbg.h"),
		src("public/filesystem.h"),
		src("public/gamebspfile.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/iscratchpad3d.h"),
		src("public/mathlib.h"),
		src("public/mpi/mpi.h"),
		src("public/mpi/mpidefs.h"),
		src("public/mpi/mpio.h"),
		src("public/mpi/mpi_errno.h"),
		src("public/phyfile.h"),
		src("public/physdll.h"),
		src("public/plane.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/scratchpad3d.h"),
		src("public/scratchpadutils.h"),
		src("public/studio.h"),
		src("public/terrainmod.h"),
		src("public/tgaloader.h"),
		src("public/tokenreader.h"),
		src("public/trace.h"),
		src("public/utlbuffer.h"),
		src("public/utldict.h"),
		src("public/utlhash.h"),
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
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
		src("public/vtf/vtf.h"),
		src("public/wadtypes.h"),
		src("public/worldsize.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_USRDLL", "WIN32", "_WINDOWS", "MPI", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_USRDLL", "WIN32", "_WINDOWS", "MPI", "PROTECTED_THINGS_DISABLE" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	prebuildcommands {
		"if not exist " .. src2("lib/common") .. "libmysql.lib {COPYFILE} " .. src2("utils/mysqlpp/mysql/lib") .. "libmysql.lib " .. src2("lib/common") .. "libmysql.lib",
	}

	buildcommands {
		"if not exist " .. buildpath2("lib/common") .. "libmysql.dll {COPYFILE} " .. src2("utils/mysqlpp/mysql/lib") .. "libmysql.dll " .. buildpath2("lib/common") .. "libmysql.dll",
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

	postbuildcommands {
		"if not exist " .. src2("../bin") .. "libmysql.dll {COPYFILE} " .. src2("utils/mysqlpp/mysql/lib") .. "libmysql.dll " .. src2("../bin") .. "libmysql.dll",
	}
