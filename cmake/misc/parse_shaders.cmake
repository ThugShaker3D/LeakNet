#=============================================================================
# parse_shaders.cmake
#
# $
#=============================================================================

include_guard( GLOBAL )

function( target_shaders )

	cmake_parse_arguments(
		ARGS
		"DX9;DX8;DX8_VSH;DX8_PSH"
		"TARGET;WORKING_DIRECTORY"
		"SOURCES"
		${ARGN}
	)

	if( NOT ARGS_SOURCES )
		return()
	endif()

	#message( STATUS "ARGS_DX9: ${ARGS_DX9}" )
	#message( STATUS "ARGS_DX8: ${ARGS_DX8}" )
	#message( STATUS "ARGS_DX8_PSH: ${ARGS_DX8_PSH}" )
	#message( STATUS "ARGS_DX8_VSH: ${ARGS_DX8_VSH}" )
	#message( STATUS "ARGS_TARGET: ${ARGS_TARGET}" )
	#message( STATUS "ARGS_WORKING_DIRECTORY: ${ARGS_WORKING_DIRECTORY}" )
	#message( STATUS "ARGS_SOURCES: ${ARGS_SOURCES}" )

	set( PERL_EXE "perl" )
	if( WIN32 )
		set( PERL_EXE "${SRCDIR}/devtools/bin/perl.exe" )
	endif()

	foreach( SRCFILE ${ARGS_SOURCES} )
		set( _FILENAME )
		get_filename_component( _FILENAME ${SRCFILE} NAME_WLE )

		if( ARGS_DX9 )
			set( PREP_FILE "${SRCDIR}/devtools/bin/fxc_prep.pl" )
			set( IN_FILE "${_FILENAME}.fxc" )
			set( OUT_FILE "${ARGS_WORKING_DIRECTORY}/fxctmp9/${_FILENAME}.inc" )
		elseif( ARGS_DX8 )
			if( ARGS_DX8_VSH )
				set( PREP_FILE "${SRCDIR}/devtools/bin/vsh_prep.pl" )
				set( IN_FILE "${_FILENAME}.vsh" )
				set( OUT_FILE "${ARGS_WORKING_DIRECTORY}/vshtmp9/${_FILENAME}.inc" )
			elseif( ARGS_DX8_PSH )
				set( PREP_FILE "${SRCDIR}/devtools/bin/psh_prep.pl" )
				set( IN_FILE "${_FILENAME}.psh" )
				set( OUT_FILE "${ARGS_WORKING_DIRECTORY}/pshtmp9/${_FILENAME}.inc" )
			endif()
		endif()

		add_custom_command(
			OUTPUT ${OUT_FILE}

			COMMAND ${PERL_EXE}

			ARGS	${PREP_FILE} -dx9 ${IN_FILE}

			DEPENDS ${SRCFILE}

			WORKING_DIRECTORY ${ARGS_WORKING_DIRECTORY}

			COMMENT "Compiling shader file ${_FILENAME}..."

			VERBATIM
		)

		target_sources(
			${ARGS_TARGET} PRIVATE
			${OUT_FILE}
		)

		source_group(
			"Shaders//Compiled"
			FILES
			${OUT_FILE}
		)
	endforeach()

endfunction()

function( parse_shaders target rootpath file )
	file( STRINGS ${file} shaders )

	set( fxc_shader_list )
	set( vsh_shader_list )
	set( psh_shader_list )

	message( STATUS "[${target}] Parsing shader list..." )
	while( shaders )
		list( POP_FRONT shaders _LINE )

		# skip comments
		if( NOT ${_LINE} MATCHES "//" )
			if( ${_LINE} MATCHES "([A-Za-z0-9_]+.fxc)" )
				string( REGEX MATCH "([A-Za-z0-9_]+.fxc)" fxc_shader ${_LINE} )
				list( APPEND fxc_shader_list "${rootpath}/${fxc_shader}" )
			endif()

			if( ${_LINE} MATCHES "([A-Za-z0-9_]+.vsh)" )
				string( REGEX MATCH "([A-Za-z0-9_]+.vsh)" vsh_shader ${_LINE} )
				list( APPEND vsh_shader_list "${rootpath}/${vsh_shader}" )
			endif()

			if( ${_LINE} MATCHES "([A-Za-z0-9_]+.psh)" )
				string( REGEX MATCH "([A-Za-z0-9_]+.psh)" psh_shader ${_LINE} )
				list( APPEND psh_shader_list "${rootpath}/${psh_shader}" )
			endif()
		endif()
	endwhile()
	message( STATUS "[${target}] DONE!" )

	target_shaders( TARGET ${target} WORKING_DIRECTORY ${rootpath} DX9			SOURCES ${fxc_shader_list} )
	target_shaders( TARGET ${target} WORKING_DIRECTORY ${rootpath} DX8	DX8_VSH	SOURCES ${vsh_shader_list} )
	target_shaders( TARGET ${target} WORKING_DIRECTORY ${rootpath} DX8	DX8_PSH	SOURCES ${psh_shader_list} )

	target_sources(
		${target} PRIVATE
		${fxc_shader_list} ${vsh_shader_list} ${psh_shader_list}
	)

	source_group(
		"Shaders"
		FILES
		${fxc_shader_list} ${vsh_shader_list} ${psh_shader_list}
	)
endfunction()