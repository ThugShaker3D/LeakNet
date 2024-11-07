cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SHADERAPIDX8_SOURCE_FILES )
BEGIN_SRC( SHADERAPIDX8_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/characterset.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/Public/imageloader.cpp"
			"${SRCDIR}/Public/interface.cpp"
			"${SRCDIR}/public/KeyValues.cpp"
			"${SRCDIR}/Public/mathlib.cpp"
			"${SRCDIR}/public/mempool.cpp"
			#"${SRCDIR}/public/tier0/memoverride.cpp"
			"${SRCDIR}/public/utlbuffer.cpp"
			"${SRCDIR}/Public/utlsymbol.cpp"

			"CMaterialSystemStats.cpp"
			"ColorFormatDX8.cpp"
			"MeshDX8.cpp"
			"Recording.cpp"
			"ShaderAPIDX8.cpp"
			"ShaderShadowDX8.cpp"
			"TextureDX8.cpp"
			"TransitionTable.cpp"
			"vertexdecl.cpp"
			"VertexShaderDX8.cpp"
		#}
	)
END_SRC( SHADERAPIDX8_SOURCE_FILES "Source Files" )

set( SHADERAPIDX8_HEADER_FILES )
BEGIN_SRC( SHADERAPIDX8_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/dx8sdk/include/d3d8.h"
			"${SRCDIR}/dx8sdk/include/d3d8caps.h"
			"${SRCDIR}/dx8sdk/include/d3d8types.h"
			"${SRCDIR}/dx8sdk/include/d3dx8.h"
			"${SRCDIR}/dx8sdk/include/d3dx8core.h"
			"${SRCDIR}/dx8sdk/include/d3dx8effect.h"
			"${SRCDIR}/dx8sdk/include/d3dx8math.h"
			"${SRCDIR}/dx8sdk/include/d3dx8mesh.h"
			"${SRCDIR}/dx8sdk/include/d3dx8shape.h"
			"${SRCDIR}/dx8sdk/include/d3dx8tex.h"

			#"${SRCDIR}/dx9sdk/include/d3d9.h"
			#"${SRCDIR}/dx9sdk/include/d3d9caps.h"
			#"${SRCDIR}/dx9sdk/include/d3d9types.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9anim.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9core.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9effect.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9math.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9mesh.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9shader.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9shape.h"
			#"${SRCDIR}/dx9sdk/include/d3dx9tex.h"

			"${SRCDIR}/utils/scenemanager/workspace.h"

			"CMaterialSystemStats.h"
			"ColorFormatDX8.h"
			"dynamicib.h"
			"dynamicvb.h"
			"IMeshDX8.h"
			"locald3dtypes.h"
			"Recording.h"
			"ShaderAPIDX8.h"
			"ShaderAPIDX8_Global.h"
			"ShaderShadowDX8.h"
			"stubd3ddevice.h"
			"TextureDX8.h"
			"TransitionTable.h"
			"vertexdecl.h"
			"VertexShaderDX8.h"

			"${SRCDIR}/dx8sdk/include/d3dx8math.inl"
			"${SRCDIR}/dx9sdk/include/d3dx9math.inl"
		#}
	)
END_SRC( SHADERAPIDX8_HEADER_FILES "Header Files" )

add_object(
	TARGET shaderapidx8
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin"
	INSTALL_OUTNAME "shaderapidx9"
	SOURCES ${SHADERAPIDX8_SOURCE_FILES} ${SHADERAPIDX8_HEADER_FILES}
)

target_include_directories(
	shaderapidx8 PRIVATE

	"${SRCDIR}/dx9sdk/include"

	"${SRCDIR}/materialsystem"
)

target_compile_definitions(
	shaderapidx8 PRIVATE

	SHADERAPIDX9
	IMAGE_LOADER_NO_DXTC
	SHADER_DLL_EXPORT
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
	PROTECTED_THINGS_ENABLE
)

target_link_libraries(
	shaderapidx8 PRIVATE

	"$<${IS_WINDOWS}:odbc32>"
	"$<${IS_WINDOWS}:odbccp32>"

	#"${SRCDIR}/dx9sdk/lib/d3d9.lib"
	#"${SRCDIR}/dx9sdk/lib/d3dx9.lib"
	d3d9 # Windows SDK
	$<$<CONFIG:Release>:${SRCDIR}/dx9sdk/native/release/lib/x86/d3dx9.lib>
	$<$<CONFIG:Debug>:${SRCDIR}/dx9sdk/native/debug/lib/x86/d3dx9d.lib>
)
