cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( BSPPACK_SOURCE_FILES )
BEGIN_SRC( BSPPACK_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_tools.cpp"

			"${SRCDIR}/utils/common/bsplib.cpp"
			"${SRCDIR}/utils/common/cmdlib.cpp"
			"${SRCDIR}/utils/common/scriplib.cpp"

			"bsppack.cpp"
		#}
	)
END_SRC( BSPPACK_SOURCE_FILES "Source Files" )

set( BSPPACK_HEADER_FILES )
BEGIN_SRC( BSPPACK_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/public/filesystem_tools.h"
			"${SRCDIR}/public/ibsppack.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
		#}
	)
END_SRC( BSPPACK_HEADER_FILES "Header Files" )

add_object(
	TARGET bsppack
	MODULE
	PROPERTY_FOLDER "Utils//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin"
	SOURCES ${BSPPACK_SOURCE_FILES} ${BSPPACK_HEADER_FILES}
)

target_include_directories(
	bsppack PRIVATE

	"${SRCDIR}/utils/common"
)

target_compile_definitions(
	bsppack PRIVATE

	BSPPACK_EXPORTS
)

target_link_libraries(
	bsppack PRIVATE

	mathlib
)
