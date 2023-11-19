workspace "everything"
	configurations { "Debug", "Release" }

--	defines {
--		
--	}

	filter "system:Windows"
		defines {
			"_CRT_SECURE_NO_WARNINGS",
			"_WIN32",
		}
	filter {}

	vpaths {
		["Header_Files/*"] = { "**.h", "**.hpp" },
		["Source_Files/*"] = { "**.c", "**.cpp" },
		["*"] = "premake5.lua"
	}

	buildpath = function(p) return "%{wks.location}/../"..p.."/" end
	buildpath2 = function(p) return "%{wks.location}../"..p.."/" end -- Welp
	src = function(p) return "%{wks.location}/"..p.."/" end
	src2 = function(p) return "%{wks.location}"..p.."/" end -- Welp

	characterset "MBCS"
	symbols "On"
	symbolspath "$(OutDir)$(TargetName).pdb"


	buildmessage "Compiling %{prj.name}"

	filter "configurations:Release"
		optimize "Speed"
	filter {}



	group "Low-level"
	include "tier0"
