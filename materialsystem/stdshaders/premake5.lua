local prj = project("stdshader_dbg")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_dbg"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basevsshader.cpp",
		"debugbumpedlightmap.cpp",
		"debugbumpedvertexlit.cpp",
		"debugfbtexture.cpp",
		"debuglightingonly.cpp",
		"debuglightmap.cpp",
		"debugluxel.cpp",
		"debugmodifyvertex.cpp",
		"debugnormalmap.cpp",
		"debugsoftwarevertexshader.cpp",
		"debugtangentspace.cpp",
		"debugunlit.cpp",
		"debugvertexlit.cpp",
		"fillrate.cpp",
		"fillrate_dx6.cpp",
		"stdshader_dbg.cpp",

		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",

		"stdshader_dbg.txt",

		"vertexlit_and_unlit_generic_vs20.fxc",
		"vertexlit_lighting_only_ps20.fxc",
		"bumpmappedlightmap.vsh",
		"bumpmappedlightmap_lightingonly_overbright1.psh",
		"bumpmappedlightmap_lightingonly_overbright2.psh",
		"debugtangentspace.vsh",
		"fillrate.psh",
		"fillrate.vsh",
		"lightingonly.vsh",
		"lightmappedgeneric_lightingonly.vsh",
		"lightmappedgeneric_lightingonly_overbright1.psh",
		"lightmappedgeneric_lightingonly_overbright2.psh",
		"unlitgeneric.psh",
		"unlitgeneric.vsh",
		"unlitgeneric_lightingonly.vsh",
		"unlitgeneric_notexture.psh",
		"vertexlitgeneric_diffbumplightingonly_twentypercent_overbright1.psh",
		"vertexlitgeneric_diffbumplightingonly_twentypercent_overbright2.psh",
		"vertexlitgeneric_diffbumptimesbase.vsh",
		"vertexlitgeneric_lightingonly_overbright1.psh",
		"vertexlitgeneric_lightingonly_overbright2.psh",
	}

	filter 'files:**.fxc'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "fxc_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"fxctmp9/%{file.basename}.inc",
		}
		buildinputs {
			"common_fxc.h",
			"common_hlsl_cpp_consts.h",
			"common_vs_fxc.h",
			"%{file.name}",
		}
	filter {}
	filter 'files:**.psh'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "psh_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"pshtmp9/%{file.basename}.inc",
		}
		buildinputs {
			"%{file.name}",
		}
	filter {}
	filter 'files:**.vsh'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "vsh_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"vshtmp9/%{file.basename}.inc",
		}
		buildinputs {
			"macros.vsh",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DBG_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DBG_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("stdshader_dx6")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_dx6"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_dbg",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basetimesmod2xenvmap.cpp",
		"cloud.cpp",
		"decalbasetimeslightmapalphablendselfillum.cpp",
		"decalmodulate.cpp",
		"eyeball.cpp",
		"fogsurface.cpp",
		"lightmappedgeneric_dx6.cpp",
		"lightmappedtwotexture.cpp",
		"modulate_dx6.cpp",
		"shadowbuild_dx6.cpp",
		"shadow_dx6.cpp",
		"skyfog.cpp",
		"sky_dx6.cpp",
		"sprite_dx6.cpp",
		"unlitgeneric_dx6.cpp",
		"unlittwotexture_dx6.cpp",
		"vertexlitgeneric_dx6.cpp",
		"viewalpha.cpp",
		"volumetricfog.cpp",
		"water_dx60.cpp",
		"worldtwotextureblend.cpp",
		"worldvertextransition_dx6.cpp",
		"writez_dx6.cpp",

		src("public/tier0/memoverride.cpp"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX6_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX6_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("stdshader_dx7")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_dx7"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_dx6",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"shatteredglass_dx7.cpp",
		"vertexlitgeneric_dx7.cpp",

		src("public/tier0/memoverride.cpp"),
	}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX7_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX7_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("stdshader_dx8")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_dx8"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public") }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_dx7",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"alienscale_dx8.cpp",
		"basetimeslightmapwet.cpp",
		"basevsshader.cpp",
		"cable.cpp",
		"eyes.cpp",
		"gooinglass.cpp",
		"jellyfish.cpp",
		"jojirium.cpp",
		"lightmappedgeneric_dx8.cpp",
		"modulate.cpp",
		"overlay_fit.cpp",
		"particlesphere.cpp",
		"predator.cpp",
		"refract_dx80.cpp",
		"shadowbuild.cpp",
		"shadowmodel.cpp",
		"shadow_dx8.cpp",
		"sprite.cpp",
		"stdshader_dx8.cpp",
		"teeth_dx8.cpp",
		"unlitgeneric_dx8.cpp",
		"unlittwotexture.cpp",
		"vertexlitgeneric_dx8.cpp",
		"water_dx80.cpp",
		"water_dx81.cpp",
		"worldvertexalpha_dx8.cpp",
		"worldvertextransition_dx8.cpp",
		"writez.cpp",
		"yuv.cpp",

		src("public/bumpvects.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",

		"stdshader_dx8.txt",

		"alienscale_overbright2_ps11.psh",
		"alienscale_overbright2_ps14.psh",
		"alienscale_ps11.psh",
		"alienscale_ps14.psh",
		"alienscale_vs11.vsh",
		"alienscale_vs14.vsh",
		"basetimeslightmapwet.psh",
		"basetimeslightmapwet.vsh",
		"bumpmappedenvmap.psh",
		"bumpmappedenvmap.vsh",
		"bumpmappedlightmap_overbright1.psh",
		"bumpmappedlightmap_overbright2.psh",
		"cable.psh",
		"cable.vsh",
		"eyes.psh",
		"eyes.vsh",
		"eyes_overbright2.psh",
		"glowwarp.vsh",
		"hotspotglow.vsh",
		"jellyfish.psh",
		"jellyfish.vsh",
		"jojirium.vsh",
		"lightmappedgeneric.psh",
		"lightmappedgeneric.vsh",
		"lightmappedgeneric_basealphamaskedenvmapv2.psh",
		"lightmappedgeneric_basetexture.psh",
		"lightmappedgeneric_basetexture.vsh",
		"lightmappedgeneric_basetextureblend.psh",
		"lightmappedgeneric_basetextureblend.vsh",
		"lightmappedgeneric_bumpmappedenvmap.psh",
		"lightmappedgeneric_bumpmappedenvmap.vsh",
		"lightmappedgeneric_bumpmappedenvmap_ps14.psh",
		"lightmappedgeneric_bumpmappedenvmap_ps14.vsh",
		"lightmappedgeneric_bumpmappedlightmap.psh",
		"lightmappedgeneric_bumpmappedlightmap.vsh",
		"lightmappedgeneric_detail.psh",
		"lightmappedgeneric_detail.vsh",
		"lightmappedgeneric_detailnotexture.psh",
		"lightmappedgeneric_detailselfilluminated.psh",
		"lightmappedgeneric_detailvertexcolor.vsh",
		"lightmappedgeneric_envmap.vsh",
		"lightmappedgeneric_envmapcameraspace.vsh",
		"lightmappedgeneric_envmapcameraspacevertexcolor.vsh",
		"lightmappedgeneric_envmapnotexture.psh",
		"lightmappedgeneric_envmapsphere.vsh",
		"lightmappedgeneric_envmapspherevertexcolor.vsh",
		"lightmappedgeneric_envmapv2.psh",
		"lightmappedgeneric_envmapvertexcolor.vsh",
	--	"lightmappedgeneric_inc.vsh",
		"lightmappedgeneric_maskedenvmapnotexture.psh",
		"lightmappedgeneric_maskedenvmapv2.psh",
		"lightmappedgeneric_multiplybylighting.psh",
		"lightmappedgeneric_multiplybylightingnotexture.psh",
		"lightmappedgeneric_multiplybylightingselfillum.psh",
		"lightmappedgeneric_notexture.psh",
		"lightmappedgeneric_selfilluminated.psh",
		"lightmappedgeneric_selfilluminatedenvmapv2.psh",
		"lightmappedgeneric_selfilluminatedmaskedenvmapv2.psh",
		"lightmappedgeneric_vertexcolor.vsh",
		"lightmappedtranslucenttexture.psh",
		"lightmappedtranslucenttexture.vsh",
	--	"macros.vsh",
		"modulate_ps11.psh",
		"overlay_fit_ps11.psh",
		"overlay_fit_vs11.vsh",
		"particlesphere.vsh",
		"predator.psh",
		"predator.vsh",
		"refract_model_vs11.vsh",
		"refract_ps11.psh",
		"refract_world_vs11.vsh",
		"screenspaceeffect.vsh",
		"shadow.psh",
		"shadowbuildtexture.psh",
		"shadowmodel.psh",
		"shadowmodel.vsh",
		"shadow_ps14.psh",
		"shadow_vs14.vsh",
		"spriterendernormal.psh",
		"spriterendertransadd.psh",
		"spriterendertranscolor.psh",
		"teeth.vsh",
		"unlitgeneric.psh",
		"unlitgeneric.vsh",
		"unlitgeneric_basealphamaskedenvmap.psh",
		"unlitgeneric_detail.psh",
		"unlitgeneric_detail.vsh",
		"unlitgeneric_detailbasealphamaskedenvmap.psh",
		"unlitgeneric_detailenvmap.psh",
		"unlitgeneric_detailenvmap.vsh",
		"unlitgeneric_detailenvmapcameraspace.vsh",
		"unlitgeneric_detailenvmapcameraspacevertexcolor.vsh",
		"unlitgeneric_detailenvmapmask.psh",
		"unlitgeneric_detailenvmapmasknotexture.psh",
		"unlitgeneric_detailenvmapnotexture.psh",
		"unlitgeneric_detailenvmapsphere.vsh",
		"unlitgeneric_detailenvmapspherevertexcolor.vsh",
		"unlitgeneric_detailenvmapvertexcolor.vsh",
		"unlitgeneric_detailnotexture.psh",
		"unlitgeneric_detailvertexcolor.vsh",
		"unlitgeneric_envmap.psh",
		"unlitgeneric_envmap.vsh",
		"unlitgeneric_envmapcameraspace.vsh",
		"unlitgeneric_envmapcameraspacevertexcolor.vsh",
		"unlitgeneric_envmapmask.psh",
		"unlitgeneric_envmapmasknotexture.psh",
		"unlitgeneric_envmapnotexture.psh",
		"unlitgeneric_envmapsphere.vsh",
		"unlitgeneric_envmapspherevertexcolor.vsh",
		"unlitgeneric_envmapvertexcolor.vsh",
	--	"unlitgeneric_inc.vsh",
		"unlitgeneric_lightingonlyworld.vsh",
		"unlitgeneric_notexture.psh",
		"unlitgeneric_vertexcolor.vsh",
		"unlittwotexture.psh",
		"unlittwotexture.vsh",
	--	"unlittwotexture_inc.vsh",
		"unlittwotexture_vertexcolor.vsh",
		"vertexlitenvmappedtexture.vsh",
		"vertexlitenvmappedtexture_cameraspace.vsh",
		"vertexlitenvmappedtexture_spheremap.vsh",
		"vertexlitgeneric.psh",
		"vertexlitgeneric_basealphamaskedenvmapv2.psh",
		"vertexlitgeneric_detail.psh",
		"vertexlitgeneric_detail.vsh",
		"vertexlitgeneric_detailbasealphamaskedenvmapv2.psh",
		"vertexlitgeneric_detailenvmap.vsh",
		"vertexlitgeneric_detailenvmapcameraspace.vsh",
		"vertexlitgeneric_detailenvmapsphere.vsh",
		"vertexlitgeneric_detailenvmapv2.psh",
		"vertexlitgeneric_detailmaskedenvmapv2.psh",
		"vertexlitgeneric_detailnotexture.psh",
		"vertexlitgeneric_detailselfilluminated.psh",
		"vertexlitgeneric_detailselfilluminatedenvmapv2.psh",
		"vertexlitgeneric_detailselfilluminatedmaskedenvmapv2.psh",
		"vertexlitgeneric_diffbumplightingonly_overbright1.psh",
		"vertexlitgeneric_diffbumplightingonly_overbright2.psh",
		"vertexlitgeneric_diffbumptimesbase.vsh",
		"vertexlitgeneric_diffbumptimesbase_overbright1.psh",
		"vertexlitgeneric_diffbumptimesbase_overbright1_translucent.psh",
		"vertexlitgeneric_diffbumptimesbase_overbright2.psh",
		"vertexlitgeneric_diffbumptimesbase_overbright2_translucent.psh",
		"vertexlitgeneric_envmapnotexture.psh",
		"vertexlitgeneric_envmappedbumpmapv2.psh",
		"vertexlitgeneric_envmappedbumpmapv2_multbyalpha.psh",
		"vertexlitgeneric_envmappedbumpmapv2_multbyalpha_ps14.psh",
		"vertexlitgeneric_envmappedbumpmapv2_ps14.psh",
		"vertexlitgeneric_envmappedbumpmap_nolighting.vsh",
		"vertexlitgeneric_envmappedbumpmap_nolighting_ps14.vsh",
		"vertexlitgeneric_envmappedbumpmap_vertlit.vsh",
		"vertexlitgeneric_envmapv2.psh",
	--	"vertexlitgeneric_inc.vsh",
		"vertexlitgeneric_maskedenvmapnotexture.psh",
		"vertexlitgeneric_maskedenvmapv2.psh",
		"vertexlitgeneric_notexture.psh",
		"vertexlitgeneric_selfilluminated.psh",
		"vertexlitgeneric_selfilluminatedenvmapv2.psh",
		"vertexlitgeneric_selfilluminatedmaskedenvmapv2.psh",
		"vertexlitgeneric_selfillumonly.psh",
		"vertexlitgeneric_selfillumonly.vsh",
		"vertexlittexture.psh",
		"vertexlittexture.vsh",
		"vertexlittexture_overbright2.psh",
		"watercheap_ps11.psh",
		"watercheap_ps14.psh",
		"watercheap_vs11.vsh",
		"watercheap_vs14.vsh",
		"waterreflect_ps11.psh",
		"waterrefract_ps11.psh",
		"water_ps14.psh",
		"water_ps14.vsh",
		"water_vs11.vsh",
		"white.psh",
		"worldtexture.psh",
		"worldtexture.vsh",
		"worldvertexalpha.psh",
		"worldvertexalpha.vsh",
		"worldvertextransition.psh",
		"worldvertextransition.vsh",
		"worldvertextransition_blendbase2.psh",
		"worldvertextransition_micros.psh",
		"worldvertextransition_micros.vsh",
		"worldvertextransition_micros_editmode.psh",
		"writeenvmapmasktoalphabuffer.psh",
		"writez.vsh",
		"writezwithheightclipplane.psh",
		"writezwithheightclipplane.vsh",
		"writezwithheightclipplane_world.vsh",
		"yuv.psh",
	}

	filter 'files:**.psh'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "psh_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"pshtmp9/%{file.basename}.inc",
		}
		buildinputs {
			"%{file.name}",
		}
	filter {}
	filter 'files:**.vsh'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "vsh_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"vshtmp9/%{file.basename}.inc",
		}
		buildinputs {
			"macros.vsh",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX8_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX8_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("stdshader_dx9")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_dx9"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public"), "fxctmp9" }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_dx8",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basevsshader.cpp",
		"hsv.cpp",
		"lightmappedgeneric.cpp",
		"refract.cpp",
		"shadow.cpp",
		"shatteredglass.cpp",
		"sky.cpp",
		"stdshader_dx9.cpp",
		"teeth.cpp",
		"unlitgeneric.cpp",
		"vertexlitgeneric.cpp",
		"water.cpp",
		"worldvertexalpha.cpp",
		"worldvertextransition.cpp",

		src("public/bumpvects.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",
		"common_fxc.h",
		"common_hlsl_cpp_consts.h",
		"common_ps_fxc.h",
		"common_vs_fxc.h",

		"stdshader_dx9.txt",

		"hsv_ps20.fxc",
		"lightmappedgeneric_ps20.fxc",
		"lightmappedgeneric_vs20.fxc",
		"refract_ps20.fxc",
		"refract_vs20.fxc",
		"screenspaceeffect_vs20.fxc",
		"shadow_ps20.fxc",
		"shadow_vs20.fxc",
		"shatteredglass_ps20.fxc",
		"shatteredglass_vs20.fxc",
		"teeth_vs20.fxc",
		"vertexlit_and_unlit_generic_ps20.fxc",
		"vertexlit_and_unlit_generic_vs20.fxc",
		"watercheap_ps20.fxc",
		"watercheap_vs20.fxc",
		"water_ps20.fxc",
		"water_vs20.fxc",
		"worldvertextransition_ps20.fxc",
		"worldvertextransition_vs20.fxc",
	}

	filter 'files:**.fxc'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "fxc_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"fxctmp9/%{file.basename}.inc",
		}
		buildinputs {
			"common_fxc.h",
			"common_hlsl_cpp_consts.h",
			"common_ps_fxc.h",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX9_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DX9_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("stdshader_hdr_dx9")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_hdr_dx9"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public"), "fxctmp9" }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_dx9",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basevsshader.cpp",
		"bloom.cpp",
		"blurfilterx.cpp",
		"blurfiltery.cpp",
		"downsample.cpp",
		"hsv.cpp",
		"lightmappedgeneric_hdr.cpp",
		"refract.cpp",
		"shadow.cpp",
		"shatteredglass.cpp",
		"stdshader_hdr_dx9.cpp",
		"teeth.cpp",
		"unlitgeneric_hdr.cpp",
		"vertexlitgeneric_hdr.cpp",
		"water.cpp",
		"worldvertexalpha.cpp",

		src("public/bumpvects.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",
		"common_fxc.h",
		"common_hdr.h",
		"common_hlsl_cpp_consts.h",
		"common_ps_fxc.h",
		"common_vs_fxc.h",

		"stdshader_hdr_dx9.txt",

		"bloom_ps20.fxc",
		"blurfilter_ps20.fxc",
		"blurfilter_vs20.fxc",
		"downsample_ps20.fxc",
		"downsample_vs20.fxc",
		"hsv_ps20.fxc",
		"lightmappedgeneric_hdr_ps20.fxc",
		"lightmappedgeneric_hdr_vs20.fxc",
		"refract_ps20.fxc",
		"refract_vs20.fxc",
		"screenspaceeffect_vs20.fxc",
		"shadow_ps20.fxc",
		"shadow_vs20.fxc",
		"shatteredglass_ps20.fxc",
		"shatteredglass_vs20.fxc",
		"showdestalpha_ps20.fxc",
		"sky_ps20.fxc",
		"sky_vs20.fxc",
		"teeth_vs20.fxc",
		"vertexlit_and_unlit_generic_hdr_ps20.fxc",
		"vertexlit_and_unlit_generic_hdr_vs20.fxc",
		"watercheap_ps20.fxc",
		"watercheap_vs20.fxc",
		"water_ps20.fxc",
		"water_vs20.fxc",
		"worldvertexalpha_ps20.fxc",
		"worldvertextransition_ps20.fxc",
		"worldvertextransition_vs20.fxc",
	}

	filter 'files:**.fxc'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "fxc_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"fxctmp9/%{file.basename}.inc",
		}
		buildinputs {
			"common_fxc.h",
			"common_hlsl_cpp_consts.h",
			"common_ps_fxc.h",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "HDR", "stdshader_hdr_dx9_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "HDR", "stdshader_hdr_dx9_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("shader_nvfx")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_nvfx"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public"), "fxctmp9_nv3x" }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"stdshader_hdr_dx9",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basevsshader.cpp",
		"hsv.cpp",
		"lightmappedgeneric.cpp",
		"refract.cpp",
		"shader_nvfx.cpp",
		"shadow.cpp",
		"shatteredglass.cpp",
		"sky.cpp",
		"teeth.cpp",
		"unlitgeneric.cpp",
		"vertexlitgeneric.cpp",
		"water.cpp",
		"worldvertexalpha.cpp",
		"worldvertextransition.cpp",

		src("public/bumpvects.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",
		"common_fxc.h",
		"common_hlsl_cpp_consts.h",
		"common_ps_fxc.h",
		"common_vs_fxc.h",

		"shader_nvfx.txt",

		"hsv_ps20.fxc",
		"lightmappedgeneric_ps20.fxc",
		"lightmappedgeneric_vs20.fxc",
		"refract_ps20.fxc",
		"refract_vs20.fxc",
		"screenspaceeffect_vs20.fxc",
		"shadow_ps20.fxc",
		"shadow_vs20.fxc",
		"shatteredglass_ps20.fxc",
		"shatteredglass_vs20.fxc",
		"teeth_vs20.fxc",
		"vertexlit_and_unlit_generic_ps20.fxc",
		"vertexlit_and_unlit_generic_vs20.fxc",
		"watercheap_ps20.fxc",
		"watercheap_vs20.fxc",
		"water_ps20.fxc",
		"water_vs20.fxc",
		"worldvertextransition_ps20.fxc",
		"worldvertextransition_vs20.fxc",
	}

	filter 'files:**.fxc'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "fxc_prep.pl -dx9 -nv3x -ps20a %{file.name}",
		}
		buildoutputs {
			"fxctmp9_nv3x/%{file.basename}.inc",
		}
		buildinputs {
			"common_fxc.h",
			"common_hlsl_cpp_consts.h",
			"common_ps_fxc.h",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "PS20A", "NV3X", "shader_nvfx_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "PS20A", "NV3X", "shader_nvfx_DLL_EXPORT" }
	filter {}

	buildcommands {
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



local prj = project("shader_nvfx_ps20")
	prj.build_folders = {"bin"}
	language "C++"
	kind "SharedLib"
	targetname "%{prj.name}"
	local tdir = "%{cfg.buildcfg}_nvfx_ps20"
	targetdir(tdir)
--	targetdir(buildpath("bin"))

--	flags {
--		"NoCopyLocal"
--	}

	includedirs { src("common"), src("public"), "fxctmp9_nv3x_ps20" }
	libdirs { src("lib/common"), src("lib/public") }
	staticruntime "On"

	dependson {
		"shaderlib",
		"tier0",
		"vstdlib",

		-- VXP: For a proper compilation, shaders should not be built in parallel.
		-- Cause perl scripts, you know... tmpshader.h stuff
		"shader_nvfx",
	}

	-- Link a static library instead of adding it to the project
	links {
		"shaderlib.lib",
		"tier0.lib",
		"vstdlib.lib",
	}

	files {
		"basevsshader.cpp",
		"hsv.cpp",
		"lightmappedgeneric.cpp",
		"refract.cpp",
		"shader_nvfx.cpp",
		"shadow.cpp",
		"shatteredglass.cpp",
		"sky.cpp",
		"teeth.cpp",
		"unlitgeneric.cpp",
		"vertexlitgeneric.cpp",
		"water.cpp",
		"worldvertexalpha.cpp",
		"worldvertextransition.cpp",

		src("public/bumpvects.cpp"),
		src("public/mathlib.cpp"),
		src("public/tier0/memoverride.cpp"),
		src("public/vmatrix.cpp"),

		"basevsshader.h",
		"common_fxc.h",
		"common_hlsl_cpp_consts.h",
		"common_ps_fxc.h",
		"common_vs_fxc.h",

		"shader_nvfx.txt",

		"hsv_ps20.fxc",
		"lightmappedgeneric_ps20.fxc",
		"lightmappedgeneric_vs20.fxc",
		"refract_ps20.fxc",
		"refract_vs20.fxc",
		"screenspaceeffect_vs20.fxc",
		"shadow_ps20.fxc",
		"shadow_vs20.fxc",
		"shatteredglass_ps20.fxc",
		"shatteredglass_vs20.fxc",
		"teeth_vs20.fxc",
		"vertexlit_and_unlit_generic_ps20.fxc",
		"vertexlit_and_unlit_generic_vs20.fxc",
		"watercheap_ps20.fxc",
		"watercheap_vs20.fxc",
		"water_ps20.fxc",
		"water_vs20.fxc",
		"worldvertextransition_ps20.fxc",
		"worldvertextransition_vs20.fxc",
	}

	filter 'files:**.fxc'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "fxc_prep.pl -dx9 -nv3x %{file.name}",
		}
		buildoutputs {
			"fxctmp9_nv3x_ps20/%{file.basename}.inc",
		}
		buildinputs {
			"common_fxc.h",
			"common_hlsl_cpp_consts.h",
			"common_ps_fxc.h",
			"%{file.name}",
		}
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "NV3X", "shader_nvfx_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "NV3X", "shader_nvfx_DLL_EXPORT" }
	filter {}

	buildcommands {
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