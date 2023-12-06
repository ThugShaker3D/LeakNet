-- VXP: TODO: Put compiled binaries to a separate directory,
-- then symlink them into the root folder.
-- This will be handy for fast-switching build configurations,
-- and faster build deployment.
-- Disable this switch when symlinking batches are done and working
USE_LEGACY_BUILD_FOLDER = true

workspace "everything"
	configurations { "Debug", "Release" }

--	defines {
--		
--	}

	filter "system:Windows"
		defines {
			"_CRT_SECURE_NO_WARNINGS",
			"_WIN32",
			"_MBCS",
		}
	filter {}

	vpaths {
		["Header Files"] = { "**.h", "**.hpp" },
		["Source Files"] = { "**.c", "**.cpp" },
		["Shaders"] = { "**.fxc", "**.psh", "**.vsh" },
		["*"] = "premake5.lua"
	}

	if USE_LEGACY_BUILD_FOLDER then
		buildpath = function(p) return "%{wks.location}/../"..p.."/" end
		buildpath2 = function(p) return "%{wks.location}../"..p.."/" end -- Welp
	else
		buildpath = function(p) return "%{wks.location}/build/%{cfg.buildcfg}/"..p.."/" end
		buildpath2 = function(p) return "%{wks.location}build/%{cfg.buildcfg}/"..p.."/" end -- Welp
	end

	src = function(p) return "%{wks.location}/"..p.."/" end
	src2 = function(p) return "%{wks.location}"..p.."/" end -- Welp

	characterset "MBCS"
	symbols "On"
	symbolspath "$(OutDir)$(TargetName).pdb"


	buildmessage "Compiling %{prj.name}"

	filter "configurations:Release"
		optimize "Speed"
	filter {}



	group "Common"
	include "tier0"
	include "vstdlib"
	include "unitlib"
	include "vtf"
	include "shaderlib"
	include "materialsystem/stdshaders"
	include "materialsystem/shaderempty"
	include "materialsystem/shaderdx8"
	include "materialsystem/shaderdx8/playback"
	include "materialsystem"
	include "utils/mxtk/msvc"
	include "vgui2/vgui_surfacelib"
	include "vgui2/src"
	include "vgui2/controls"
	include "studiorender"
	include "filesystem/filesystem_stdio"
	include "appframework"
	include "vguimatsurface"
	include "gameui"
	include "tracker/serverbrowser"
	include "engine/voice_codecs/miles"
	include "engine/voice_codecs/minimp3"

	group "Physics/IVP"
	include "ivp/havana/havok/hk_base"
	include "ivp/havana/havok/hk_math"
	include "ivp/ivp_workspaces_src/win32"

	group "Physics"
	include "vphysics"

	group "Tools"
	include "utils/vmpi"
	include "utils/vbspinfo"
	include "utils/vbsp"
	include "utils/vrad"
	include "utils/vrad_launcher"
	include "utils/vvis"
	include "utils/vvis_launcher"
