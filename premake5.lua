workspace "everything"
	configurations { "Debug", "Release" }

	buildpath = function(p) return "%{wks.location}/../"..p.."/" end
	src = function(p) return "%{wks.location}/"..p.."/" end

	characterset "MBCS"
	symbolspath "$(OutDir)$(TargetName).pdb"
	
	include "tier0"