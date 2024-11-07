#=============================================================================
# source_cryptlib_include.cmake
#
# Includes needed to link cryptopp
#=============================================================================

include_guard( GLOBAL )

set(
	VALVE_CRYPTO_SOURCES

	"${SRCDIR}/common/crypto.cpp"
)

set_source_files_properties(
	"${SRCDIR}/common/crypto.cpp"
	PROPERTIES SKIP_PRECOMPILE_HEADERS ON
)

function( target_include_crypto target )

	target_sources(
		${target} PRIVATE
		${VALVE_CRYPTO_SOURCES}
	)

	target_compile_definitions(
		${target} PRIVATE

		# HACKHACK: for some reason bswap_ crap is undefined
		# "Copied" from byteswap.h
		"$<${IS_POSIX}:bswap_16=__bswap_16>"
		"$<${IS_POSIX}:bswap_32=__bswap_32>"
		"$<${IS_POSIX}:bswap_64=__bswap_64>"
	)

	target_link_libraries(
		${target} PRIVATE

		vpklib
		cryptopp
	)

endfunction()
