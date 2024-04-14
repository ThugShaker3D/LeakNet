-- No precompiled headers (common):
--	../common/KeyFrame/keyframe.cpp
--	../game_shared/bone_setup.cpp
--	../game_shared/characterset.cpp
--	../game_shared/checksum_crc.cpp
--	../game_shared/choreoactor.cpp
--	../game_shared/choreochannel.cpp
--	../game_shared/choreoevent.cpp
--	../game_shared/choreoscene.cpp
--	../game_shared/rope_helpers.cpp
--	../game_shared/sheetsimulator.cpp
--	../public/tier0/memoverride.cpp
--	../public/bitbuf.cpp
--	../public/CollisionUtils.cpp
--	../public/convar.cpp
--	../public/dt_send.cpp
--	../public/Editor_SendCommand.cpp
--	../public/filesystem_helpers.cpp
--	../public/interface.cpp
--	../public/KeyValues.cpp
--	../public/Mathlib.cpp
--	../public/measure_section.cpp
--	../public/mem_fgets.cpp
--	../public/MemPool.cpp
--	../public/networkvar.cpp
--	../public/rope_physics.cpp
--	../public/server_class.cpp
--	../public/simple_physics.cpp
--	../public/StringRegistry.cpp
--	../public/studio.cpp
--	../public/UtlBuffer.cpp
--	../public/utlsymbol.cpp
--	../public/vmatrix.cpp
--	gamehandle.cpp
--	h_export.cpp
--	init_factory.cpp
--	mapentities.cpp
--	sendproxy.cpp
--	textstatsmgr.cpp
--	stdafx.cpp

	filter "files:**common/keyframe/keyframe.cpp" flags { "NoPCH" }
	filter "files:**game_shared/bone_setup.cpp" flags { "NoPCH" }
	filter "files:**public/characterset.cpp" flags { "NoPCH" }
	filter "files:**public/checksum_crc.cpp" flags { "NoPCH" }
	filter "files:**game_shared/choreoactor.cpp" flags { "NoPCH" }
	filter "files:**game_shared/choreochannel.cpp" flags { "NoPCH" }
	filter "files:**game_shared/choreoevent.cpp" flags { "NoPCH" }
	filter "files:**game_shared/choreoscene.cpp" flags { "NoPCH" }
	filter "files:**game_shared/rope_helpers.cpp" flags { "NoPCH" }
	filter "files:**game_shared/sheetsimulator.cpp" flags { "NoPCH" }
	filter "files:**public/tier0/memoverride.cpp" flags { "NoPCH" }
	filter "files:**public/bitbuf.cpp" flags { "NoPCH" }
	filter "files:**public/collisionutils.cpp" flags { "NoPCH" }
	filter "files:**public/convar.cpp" flags { "NoPCH" }
	filter "files:**public/dt_send.cpp" flags { "NoPCH" }
	filter "files:**public/editor_sendcommand.cpp" flags { "NoPCH" }
	filter "files:**public/filesystem_helpers.cpp" flags { "NoPCH" }
	filter "files:**public/interface.cpp" flags { "NoPCH" }
	filter "files:**public/keyvalues.cpp" flags { "NoPCH" }
	filter "files:**public/mathlib.cpp" flags { "NoPCH" }
	filter "files:**public/measure_section.cpp" flags { "NoPCH" }
	filter "files:**public/mem_fgets.cpp" flags { "NoPCH" }
	filter "files:**public/mempool.cpp" flags { "NoPCH" }
	filter "files:**public/networkvar.cpp" flags { "NoPCH" }
	filter "files:**public/rope_physics.cpp" flags { "NoPCH" }
	filter "files:**public/server_class.cpp" flags { "NoPCH" }
	filter "files:**public/simple_physics.cpp" flags { "NoPCH" }
	filter "files:**public/stringregistry.cpp" flags { "NoPCH" }
	filter "files:**public/studio.cpp" flags { "NoPCH" }
	filter "files:**public/utlbuffer.cpp" flags { "NoPCH" }
	filter "files:**public/utlsymbol.cpp" flags { "NoPCH" }
	filter "files:**public/vmatrix.cpp" flags { "NoPCH" }
--	filter "files:gamehandle.cpp" flags { "NoPCH" }
	filter "files:h_export.cpp" flags { "NoPCH" }
	filter "files:init_factory.cpp" flags { "NoPCH" }
	filter "files:mapentities.cpp" flags { "NoPCH" }
	filter "files:sendproxy.cpp" flags { "NoPCH" }
	filter "files:textstatsmgr.cpp" flags { "NoPCH" }
--	filter "files:stdafx.cpp" flags { "NoPCH" }
	filter {}
