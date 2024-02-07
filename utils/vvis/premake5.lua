local prj = project("vvis")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib" -- StaticLib, ConsoleApp
--	targetname "%{prj.name}"
	targetname "vvis_dll"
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
	}
	libdirs { src("lib/common"), src("lib/public"), src("lib/vmpi") }
--	ignoredefaultlibraries { "libcmtd" }
	staticruntime "On"

	dependson {
		"tier0",
		"vstdlib",
		"vmpi",
	}

	-- Link a static library instead of adding it to the project
	links {
		"tier0.lib",
		"vstdlib.lib",
		"vmpi.lib",
		"libmysql.lib", -- Instead of utils/vmpi/mysql/lib/opt/libmySQL.lib one
		"ws2_32.lib",
	--	"legacy_stdio_definitions.lib",
	}

	files {
		"../common/bsplib.cpp",
		"../common/cmdlib.cpp",
		"../common/mpi_stats.cpp",
		"../common/mysqldatabase.cpp",
		"../common/pacifier.cpp",
		"../common/scriplib.cpp",
		"../common/threads.cpp",
		"../common/vmpi_tools_shared.cpp",
		"../vmpi/mysql_wrapper.cpp",
		"../vmpi/vmpi_distribute_work.cpp",
		"flow.cpp",
		"mpivis.cpp",
		"vvis.cpp",
		"waterdist.cpp",

		src("public/characterset.cpp"),
		src("public/checksum_crc.cpp"),
		src("public/checksum_md5.cpp"),
		src("public/collisionutils.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),

		"../common/bsplib.h",
		"../common/cmdlib.h",
		"../common/isqldbreplytarget.h",
		"../common/ivvisdll.h",
		"../common/mysqldatabase.h",
		"../common/pacifier.h",
		"../common/scriplib.h",
		"../common/threads.h",
		"../vmpi/vmpi_distribute_work.h",
		"mpivis.h",
		"vis.h",

		src("public/amd3dx.h"),
		src("public/basetypes.h"),
		src("public/bspfile.h"),
		src("public/bspflags.h"),
		src("public/bsptreedata.h"),
		src("public/bumpvects.h"),
		src("public/checksum_crc.h"),
		src("public/checksum_md5.h"),
		src("public/cmodel.h"),
		src("public/commonmacros.h"),
		src("public/tier0/dbg.h"),
		src("public/gamebspfile.h"),
		src("public/mathlib.h"),
		src("public/mpi/mpi.h"),
		src("public/mpi/mpidefs.h"),
		src("public/mpi/mpio.h"),
		src("public/mpi/mpi_errno.h"),
		src("public/plane.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/platform.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vcollide.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),
		src("public/wadtypes.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_USRDLL", "WIN32", "WINDOWS", "MPI", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_USRDLL", "WIN32", "WINDOWS", "MPI", "PROTECTED_THINGS_DISABLE" }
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
