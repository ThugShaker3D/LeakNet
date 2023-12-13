local prj = project("hlmv")
	prj.build_folders = {"bin"}
	language "C++"
	kind "WindowedApp"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs {
		src("statemachine"),
		src("utils/mxtk/include"),
		src("utils/common"),
		src("public"),
		src("game_shared"),
		src("game_shared/tf2"),
	}
	libdirs { src("lib/common"), src("lib/public") }
	ignoredefaultlibraries { "LIBC" }
	staticruntime "On"

	entrypoint "mainCRTStartup"

	dependson {
		"mxtoolkitwin32",
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"mxtk.lib",
		"s3tc.lib",
		"tier0.lib",
		"vstdlib.lib",
		"comctl32.lib",
		"winmm.lib",
	}

	files {
		"attachments_window.cpp",
		"controlpanel.cpp",
		"fileassociation.cpp",
		"matsyswin.cpp",
		"mdlviewer.cpp",
		"mxlineedit2.cpp",
		"pakviewer.cpp",
		"physmesh.cpp",
		"studio_flex.cpp",
		"studio_render.cpp",
		"studio_utils.cpp",
		"sys_win.cpp",
		"viewersettings.cpp",

		src("game_shared/bone_setup.cpp"),
		src("public/characterset.cpp"),
		src("public/collisionutils.cpp"),
		src("public/filesystem_helpers.cpp"),
		src("public/filesystem_tools.cpp"),
		src("public/imageloader.cpp"),
		src("public/interface.cpp"),
		src("public/mathlib.cpp"),
		src("public/physdll.cpp"),
		src("public/utlbuffer.cpp"),
		src("public/utlsymbol.cpp"),
		src("utils/common/cmdlib.cpp"),

		"attachments_window.h",
		"controlpanel.h",
		"fileassociation.h",
		"matsyswin.h",
		"mdlviewer.h",
		"mxlineedit2.h",
		"pakviewer.h",
		"physmesh.h",
		"resource.h",
		"studiomodel.h",
		"studio_render.h",
		"sys.h",
		"viewersettings.h",

		src("game_shared/bone_setup.h"),
		src("game_shared/tf_shareddefs.h"),
		src("public/amd3dx.h"),
		src("public/appframework/iappsystem.h"),
		src("public/basehandle.h"),
		src("public/basetypes.h"),
		src("public/bspflags.h"),
		src("public/characterset.h"),
		src("public/cmodel.h"),
		src("public/collisionutils.h"),
		src("public/commonmacros.h"),
		src("public/const.h"),
		src("public/filesystem.h"),
		src("public/filesystem_helpers.h"),
		src("public/filesystem_tools.h"),
		src("public/gametrace.h"),
		src("public/ihandleentity.h"),
		src("public/imageloader.h"),
		src("public/interface.h"),
		src("public/istudiorender.h"),
		src("public/materialsystem/imaterial.h"),
		src("public/materialsystem/imaterialproxyfactory.h"),
		src("public/materialsystem/imaterialsystem.h"),
		src("public/materialsystem/imaterialsystemhardwareconfig.h"),
		src("public/materialsystem/imaterialvar.h"),
		src("public/materialsystem/imesh.h"),
		src("public/materialsystem/itexture.h"),
		src("public/materialsystem/materialsystem_config.h"),
		src("public/mathlib.h"),
		src("public/mempool.h"),
		src("public/mouthinfo.h"),
		src("public/phyfile.h"),
		src("public/physdll.h"),
		src("public/protected_things.h"),
		src("public/s3_intrf.h"),
		src("public/string_t.h"),
		src("public/studio.h"),
		src("public/tgaloader.h"),
		src("public/tier0/dbg.h"),
		src("public/tier0/fasttimer.h"),
		src("public/tier0/memdbgoff.h"),
		src("public/tier0/memdbgon.h"),
		src("public/tier0/platform.h"),
		src("public/tier0/vprof.h"),
		src("public/utlbuffer.h"),
		src("public/utllinkedlist.h"),
		src("public/utlmemory.h"),
		src("public/utlrbtree.h"),
		src("public/utlsymbol.h"),
		src("public/utlvector.h"),
		src("public/vcollide.h"),
		src("public/vcollide_parse.h"),
		src("public/vector.h"),
		src("public/vector2d.h"),
		src("public/vector4d.h"),
		src("public/vphysics/constraints.h"),
		src("public/vphysics_interface.h"),
		src("public/vstdlib/icommandline.h"),
		src("public/vstdlib/random.h"),
		src("public/vstdlib/strtools.h"),
		src("public/vstdlib/vstdlib.h"),

		src("utils/common/cmdlib.h"),
		src("utils/mxtk/include/mx/mx.h"),
		src("utils/mxtk/include/mx/mxbmp.h"),
		src("utils/mxtk/include/mx/mxbutton.h"),
		src("utils/mxtk/include/mx/mxcheckbox.h"),
		src("utils/mxtk/include/mx/mxchoice.h"),
		src("utils/mxtk/include/mx/mxchoosecolor.h"),
		src("utils/mxtk/include/mx/mxevent.h"),
		src("utils/mxtk/include/mx/mxfiledialog.h"),
		src("utils/mxtk/include/mx/mxglwindow.h"),
		src("utils/mxtk/include/mx/mxgroupbox.h"),
		src("utils/mxtk/include/mx/mximage.h"),
		src("utils/mxtk/include/mx/mxinit.h"),
		src("utils/mxtk/include/mx/mxlabel.h"),
		src("utils/mxtk/include/mx/mxlineedit.h"),
		src("utils/mxtk/include/mx/mxlinkedlist.h"),
		src("utils/mxtk/include/mx/mxlistbox.h"),
		src("utils/mxtk/include/mx/mxmatsyswindow.h"),
		src("utils/mxtk/include/mx/mxmenu.h"),
		src("utils/mxtk/include/mx/mxmenubar.h"),
		src("utils/mxtk/include/mx/mxmessagebox.h"),
		src("utils/mxtk/include/mx/mxpath.h"),
		src("utils/mxtk/include/mx/mxpcx.h"),
		src("utils/mxtk/include/mx/mxpopupmenu.h"),
		src("utils/mxtk/include/mx/mxprogressbar.h"),
		src("utils/mxtk/include/mx/mxradiobutton.h"),
		src("utils/mxtk/include/mx/mxscrollbar.h"),
		src("utils/mxtk/include/mx/mxslider.h"),
		src("utils/mxtk/include/mx/mxstring.h"),
		src("utils/mxtk/include/mx/mxtab.h"),
		src("utils/mxtk/include/mx/mxtga.h"),
		src("utils/mxtk/include/mx/mxtogglebutton.h"),
		src("utils/mxtk/include/mx/mxtooltip.h"),
		src("utils/mxtk/include/mx/mxtreeview.h"),
		src("utils/mxtk/include/mx/mxwidget.h"),
		src("utils/mxtk/include/mx/mxwindow.h"),

		"hlmviewer.rc",
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "VECTOR", "WIN32", "_WINDOWS", "PROTECTED_THINGS_DISABLE" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "WIN32", "_WINDOWS", "PROTECTED_THINGS_DISABLE" }
		linkoptions { "/SAFESEH:NO" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.exe " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.exe",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2(prj.build_folders[1]) .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.exe",
		buildpath(prj.build_folders[1]) .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.exe",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}
