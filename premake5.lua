workspace "everything"
	configurations { "Debug", "Release" }

	buildpath = function(p) return "%{wks.location}/../"..p.."/" end

	include "tier0"