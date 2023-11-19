workspace "everything"
	configurations { "Debug", "Release" }

	defines {
		"_CRT_SECURE_NO_WARNINGS",
		"_WIN32",
	}

	buildpath = function(p) return "%{wks.location}/../"..p.."/" end
	src = function(p) return "%{wks.location}/"..p.."/" end

	characterset "MBCS"
	symbols "On"
	symbolspath "$(OutDir)$(TargetName).pdb"

--	flags {
--		
--	}

	filter "configurations:Release"
		optimize "Speed"



	group "Low-level"
	include "tier0"
