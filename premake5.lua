-- Disable this switch when symlinking batches are done and working
-- VXP: NOTE: Symlinking don't work like that now. It picks up target project build directories,
-- not a "build" folder
USE_LEGACY_BUILD_FOLDER = false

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



	-- This will be handy for fast-switching build configurations,
	-- and faster build deployment.
	PROJECTS = {}
	newaction {
		trigger		= "symlink",
		description	= "Make symlink list",
		onProject	= function(prj)
		--	printf("%s", table.tostring(prj, 2))
		--	printf("%s", table.tostring(prj, 3))
		--	printf("%s", prj.buildcfg)
		--	printf("%s", prj.configs.Debug.buildtarget.relpath)
		--	printf("%s", prj.targetdir)

			-- VXP: HACK HACK
			-- It's easier to do this than unfolding tokens in buildoutputs
			-- VXP: TODO: Maybe Premake has some unfolding function already?
			local cfgpostfix = nil
			local temp = prj.configs.Debug.buildtarget.relpath
			if temp ~= nil and string.contains(temp, "Debug_") then
				local part1 = string.explode(temp, "Debug_")
				local part2 = string.explode(part1[2], "/")
			--	printf(part2[1])
				cfgpostfix = part2[1]
			end

			-- VXP: Very hacky way, but I think it should work
			if prj.build_folders == nil then return end

			-- VXP: We don't want static libs (in case I've accidentally added one to a list)
			if prj.kind == "StaticLib" then
				print(prj.targetname, prj.location, cfgpostfix or " ", prj.build_folders[1])
				return
			end
		--	return

		--	printf(prj.location)

		--	PROJECTS[prj.targetname] = prj.build_folders
			table.insert(PROJECTS, {prj.targetname, prj.location, cfgpostfix or " ", prj.build_folders})
		end,
		onEnd = function()
			local towrite = ""
		--[[
			for targetname, build_folders in pairs(PROJECTS) do
				for _, folder in pairs(build_folders) do
					printf("Adding %s folder to a %s", folder, targetname)
					towrite = towrite .. targetname .. "*" .. folder .. "\r\n"
				end
			end
		]]
			for _, project in pairs(PROJECTS) do
				local name = project[1]
				local loc = project[2]
				local cfgpostfix = project[3]
				local folders = project[4]
				for __, folder in pairs(folders) do
					printf("%s: assigning %s output folder", name, folder)
					towrite = towrite .. loc .. "*" .. name .. "*" .. cfgpostfix .. "*" .. folder .. "\r\n"
				end
			end
			io.writefile("symlink.data", towrite)
		end,
	}


	function scandir(directory)
		local i, t, popen = 0, {}, io.popen
	--	local pfile = popen('dir "'..directory..'" /b /ad')
		local pfile = popen('dir "'..directory..'" /B /A-D /S')
		for filename in pfile:lines() do
			i = i + 1
			t[i] = filename
		end
		pfile:close()
		return t
	end

	-- VXP: NOTE: This is bad
--	function isAdmin()
--		local _, errorCode = os.outputof("fsutil dirty query %systemdrive% 1>nul 2>nul")
--		return errorCode == 0
--	end

	function makeDeploy(src, dest, default_cwd)
		default_cwd = default_cwd or "%{wks.location}"

		-- VXP: This is bad. It depends on as who do we run "compile /premake"
		-- Better use separate batch
	--[[
		local cmd = ""
		if isAdmin() then -- Running as an Administrator
			-- Run mklink
			cmd = "mklink \"" .. dest .. "\" \"" .. src .. "\""
		else
			-- Run copy/RoboCopy
			cmd = "copy /Y /B \"" .. src .. "\" " .. dest .. "\""
		end
		return cmd
	]]

		return default_cwd .. "\\deploy.bat \"" .. src .. "\" \"" .. dest .. "\""
	end

	newaction {
		trigger = "switch",
		shortname = "Switch builds",
		description = "Choose build configuration for a game. [Debug,Release]",
		execute = function()
			local build_config = _ARGS[1] or "Debug"

			local cwd = os.getcwd()
			cwd = cwd:gsub( "/", "\\") -- Replace / with \
			local build_dir = "build\\" .. build_config
			local files = scandir(build_dir)
			print(cwd)
			local cwd_length = string.len(cwd) + 2 -- Include the last char and a slash
			local full_length = cwd_length + string.len(build_dir) + 1 -- Include a slash
			
			local dest_path = cwd .. "\\..\\"
			print(dest_path)
		--	print(path.getrelative(cwd, dest_path))

			for _, fname in pairs(files) do
				-- Skip lib folder
				if string.contains(fname, "\\lib\\") then goto continue end

				-- Skip all the extensions except these:
				local ext = path.getextension(fname)
			--	print(ext)
				if	ext ~= ".dll" and
					ext ~= ".pdb" and
					ext ~= ".exe" then goto continue end

				local src = string.sub(fname, full_length)
				local dest_file = dest_path .. src

				print("Trying to symlink " .. path.getname(src))
				

				-- Remove symlink or the old-style file before continuing
				local sl_exist = false
				sl_exist = os.isfile(dest_file)
				if sl_exist then os.remove(dest_file) end
				sl_exist = os.islink(dest_file)
				if sl_exist then os.remove(dest_file) end


			--[[
			--	print(src)
			--	print(path.getrelative(dest_path, src))
				local cmd = "mklink \"" .. dest_file .. "\" \"" .. cwd .. "\\" .. build_dir .. "\\" .. src .. "\""
			--	print(cmd)
				-- local result, errorCode = os.outputof(cmd)
				-- print(result, errorCode)
				local result = os.executef(cmd)
			--	print(result)
			]]

				os.executef(makeDeploy(cwd .. "\\" .. build_dir .. "\\" .. src, dest_file, cwd))

				::continue::
			end
		end,
	}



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
	include "vgui2/game_controls"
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
	include "utils/nvtristriplib"
	include "utils/studiomdl"
	include "utils/hlmviewer/src"
	include "utils/phonemeextractor"
	include "utils/hlfaceposer"
	include "utils/scenemanager"
	--include "utils/newdat" -- VXP: No need since we don't use this anymore
	include "utils/vtex"
	include "utils/unittest"
	include "utils/bsppack"
	include "utils/bspzip"
	include "utils/height2normal"
	include "utils/vtf2tga"
	include "utils/bugreporter"

	group "Engine"
	-- VXP: TODO: Dedicated Debug/Release are for Tracker/hlds_gui
	-- VXP: TODO: Check if custombuild is okay... Not sure for now
	include "engine"
	include "dedicated"
	include "worldcraft"

	group "Games"
	include "dlls"
	include "cl_dll"

	group "Common"
	include "launcher"
	include "launcher_main"

