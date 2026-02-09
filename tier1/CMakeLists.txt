cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( TIER1_SOURCE_FILES )
BEGIN_SRC( TIER1_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bitbuf.cpp"
			"characterset.cpp"
			"checksum_crc.cpp"
			"checksum_md5.cpp"
			"convar.cpp"
			"interface.cpp"
			"keyvalues.cpp"
			"mempool.cpp"
			"$<${IS_WINDOWS}:processor_detect.cpp>"
			"$<${IS_LINUX}:processor_detect_linux.cpp>"
			"stringpool.cpp"
			"strtools.cpp"
			"tokenreader.cpp"
			"utlbuffer.cpp"
			"utlsymbol.cpp"
		#}
	)
END_SRC( TIER1_SOURCE_FILES "Source Files" )

set( TIER1_HEADER_FILES )
BEGIN_SRC( TIER1_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/UtlSortVector.h"
			"${SRCDIR}/public/tier1/bitbuf.h"
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/tier1/checksum_crc.h"
			"${SRCDIR}/public/tier1/checksum_md5.h"
			"${SRCDIR}/public/tier1/convar.h"
			"${SRCDIR}/public/tier1/fmtstr.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/tier1/keyvalues.h"
			"${SRCDIR}/public/tier1/mempool.h"
			"${SRCDIR}/public/tier1/netadr.h"
			"${SRCDIR}/public/tier1/processor_detect.h"
			"${SRCDIR}/public/tier1/stringpool.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/tokenreader.h"
			"${SRCDIR}/public/tier1/utlbidirectionalset.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utldict.h"
			"${SRCDIR}/public/tier1/utlfixedlinkedlist.h"
			"${SRCDIR}/public/tier1/utlfixedmemory.h"
			"${SRCDIR}/public/tier1/utlhash.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmap.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlmultilist.h"
			"${SRCDIR}/public/tier1/utlpriorityqueue.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlstack.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
		#}
	)
END_SRC( TIER1_HEADER_FILES "Header Files" )

add_object(
	TARGET tier1
	STATIC
	SOURCES ${TIER1_SOURCE_FILES} ${TIER1_HEADER_FILES}
)
