project "mxtoolkitwin32"
	language "C++"
	kind "StaticLib"
--	targetname "%{prj.name}"
	targetname "mxtk"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { "../include/", src("common/materialsystem"), src("public") }
	staticruntime "On"

	files {
		src("utils/mxtk/src/common/**.cpp"),
		src("utils/mxtk/src/win32/**.cpp"),

		src("utils/mxtk/include/mx/**.h"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "WIN32" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "WIN32" }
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
