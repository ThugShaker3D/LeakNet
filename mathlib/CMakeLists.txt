cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( MATHLIB_SOURCE_FILES )
BEGIN_SRC( MATHLIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bumpvects.cpp"
			"mathlib.cpp"
			"vector.cpp"
			"vmatrix.cpp"
		#}
	)
END_SRC( MATHLIB_SOURCE_FILES "Source Files" )

set( MATHLIB_HEADER_FILES )
BEGIN_SRC( MATHLIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/mathlib/anorms.h"
			"${SRCDIR}/public/mathlib/bumpvects.h"
			"${SRCDIR}/public/mathlib/coordsize.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/public/mathlib/nmatrix.h"
			"${SRCDIR}/public/mathlib/nvector.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/mathlib/vplane.h"
		#}
	)
END_SRC( MATHLIB_HEADER_FILES "Header Files" )

add_object(
	TARGET mathlib
	STATIC
	SOURCES ${MATHLIB_SOURCE_FILES} ${MATHLIB_HEADER_FILES}
)

target_include_directories(
	mathlib PRIVATE

	"${SRCDIR}/public/mathlib"
)
