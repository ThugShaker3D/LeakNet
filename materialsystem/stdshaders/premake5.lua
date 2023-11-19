project "stdshader_dbg"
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
	filter {}
	filter 'files:**.psh'
		buildmessage "Preparing %{file.name} for %{prj.name}"
		buildcommands {
			src2("devtools/bin") .. "perl " .. src2("devtools/bin") .. "psh_prep.pl -dx9 %{file.name}",
		}
		buildoutputs {
			"pshtmp9/%{file.basename}.inc",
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
	filter {}

	filter "configurations:Debug"
		defines { "_DEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DBG_DLL_EXPORT" }
	filter {}

	filter "configurations:Release"
		defines { "NDEBUG", "_WINDOWS", "_USRDLL", "fopen=dont_use_fopen", "STDSHADER_DBG_DLL_EXPORT" }
	filter {}

	buildcommands {
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}%{cfg.buildcfg}/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



project "stdshader_dx6"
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
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}



project "stdshader_dx7"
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
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.dll " .. buildpath2("bin") .. "%{prj.targetname}.dll",
		"{COPYFILE} %{prj.location}" .. tdir .. "/%{prj.targetname}.pdb " .. buildpath2("bin") .. "%{prj.targetname}.pdb",
	}

	buildoutputs {
		buildpath("bin") .. "/%{prj.targetname}.dll",
		buildpath("bin") .. "/%{prj.targetname}.pdb",
	}

	buildinputs {
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.dll",
		"%{prj.location}/" .. tdir .. "/%{prj.targetname}.pdb",
	}