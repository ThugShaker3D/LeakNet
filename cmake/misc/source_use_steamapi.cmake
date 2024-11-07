#=============================================================================
# source_use_steamapi.cmake
#
# Link library with SteamAPI (platform-dependent)
#=============================================================================

include_guard( GLOBAL )

set( _INTERNAL_STEAMAPI_DIR "${SRCDIR}/public/steam" )

function( target_use_steamapi target )

	set(
		_INTERNAL_STEAMAPI_FILES

		"${_INTERNAL_STEAMAPI_DIR}/isteamapplist.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamapps.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamappticket.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamclient.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamcontroller.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamdualsense.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamfriends.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamgamecoordinator.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamgameserver.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamgameserverstats.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamhtmlsurface.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamhttp.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteaminput.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteaminventory.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteammasterserverupdater.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteammatchmaking.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteammusic.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteammusicremote.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamnetworking.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamnetworkingmessages.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamnetworkingsockets.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamnetworkingutils.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamparentalsettings.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamps3overlayrenderer.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamremoteplay.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamremotestorage.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamscreenshots.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamugc.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamuser.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamuserstats.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamutils.h"
		"${_INTERNAL_STEAMAPI_DIR}/isteamvideo.h"
		"${_INTERNAL_STEAMAPI_DIR}/matchmakingtypes.h"
		"${_INTERNAL_STEAMAPI_DIR}/steam_api.h"
		"${_INTERNAL_STEAMAPI_DIR}/steam_api.json"
		"${_INTERNAL_STEAMAPI_DIR}/steam_api_common.h"
		"${_INTERNAL_STEAMAPI_DIR}/steam_api_flat.h"
		"${_INTERNAL_STEAMAPI_DIR}/steam_api_internal.h"
		"${_INTERNAL_STEAMAPI_DIR}/steam_gameserver.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamclientpublic.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamdatagram_tickets.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamencryptedappticket.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamhttpenums.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamnetworkingfakeip.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamnetworkingtypes.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamps3params.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamtypes.h"
		"${_INTERNAL_STEAMAPI_DIR}/steamuniverse.h"
	)

	target_sources(
		${target} PRIVATE

		${_INTERNAL_STEAMAPI_FILES}
	)

	source_group(
		"SteamAPI"
		FILES
		${_INTERNAL_STEAMAPI_FILES}
	)

	target_link_libraries(
		${target} PRIVATE

		# linux32/linux64 osx32/osx64
		"$<${IS_POSIX}:${LIBPUBLIC}/libsteam_api${IMPLIB_EXT}>"

		# win32
		"$<$<AND:${IS_WINDOWS},$<NOT:${IS_64BIT}>>:${LIBPUBLIC}/steam_api${IMPLIB_EXT}>"

		# win64
		"$<$<AND:${IS_WINDOWS},${IS_64BIT}>:${LIBPUBLIC}/steam_api64${IMPLIB_EXT}>"
	)

	target_include_directories(
		${target} PRIVATE

		"${SRCDIR}/public/steam"
	)

endfunction()
