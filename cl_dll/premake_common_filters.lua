	-- No precompiled headers
	-- Debug hl2:
	-- cl_dll/hl2_hud/hud_flashlight.cpp

	filter "files:**game_shared/bone_setup.cpp" flags { "NoPCH" }
	filter "files:**game_shared/tf_shieldshared.cpp" flags { "NoPCH" }
	filter "files:**game_shared/tf_tacticalmap.cpp" flags { "NoPCH" }
	filter "files:**game_shared/rope_helpers.cpp" flags { "NoPCH" }
	filter "files:**game_shared/sheetsimulator.cpp" flags { "NoPCH" }
	filter "files:**public/bitbuf.cpp" flags { "NoPCH" }
	filter "files:**public/characterset.cpp" flags { "NoPCH" }
	filter "files:**public/checksum_crc.cpp" flags { "NoPCH" }
	filter "files:**public/client_class.cpp" flags { "NoPCH" }
	filter "files:**public/CollisionUtils.cpp" flags { "NoPCH" }
	filter "files:**public/convar.cpp" flags { "NoPCH" }
	filter "files:**public/crtmemdebug.cpp" flags { "NoPCH" }
	filter "files:**public/dt_recv.cpp" flags { "NoPCH" }
	filter "files:**public/filesystem_helpers.cpp" flags { "NoPCH" }
	filter "files:**public/ImageLoader.cpp" flags { "NoPCH" }
	filter "files:**public/interface.cpp" flags { "NoPCH" }
	filter "files:**public/Mathlib.cpp" flags { "NoPCH" }
	filter "files:**public/measure_section.cpp" flags { "NoPCH" }
	filter "files:**public/mem_fgets.cpp" flags { "NoPCH" }
	filter "files:**public/tier0/memoverride.cpp" flags { "NoPCH" }
	filter "files:**public/MemPool.cpp" flags { "NoPCH" }
	filter "files:**public/networkvar.cpp" flags { "NoPCH" }
	filter "files:**public/rope_physics.cpp" flags { "NoPCH" }
	filter "files:**public/sentence.cpp" flags { "NoPCH" }
	filter "files:**public/simple_physics.cpp" flags { "NoPCH" }
	filter "files:**public/stringregistry.cpp" flags { "NoPCH" }
	filter "files:**public/TGALoader.cpp" flags { "NoPCH" }
	filter "files:**public/UtlBuffer.cpp" flags { "NoPCH" }
	filter "files:**public/utlsymbol.cpp" flags { "NoPCH" }
	filter "files:**public/vallocator.cpp" flags { "NoPCH" }
	filter "files:**public/vmatrix.cpp" flags { "NoPCH" }
	filter "files:**public/studio.cpp" flags { "NoPCH" }
	filter "files:**in_joystick.cpp" flags { "NoPCH" }
	filter "files:**in_mouse.cpp" flags { "NoPCH" }
	filter "files:**rendertexture.cpp" flags { "NoPCH" }
	filter {}
