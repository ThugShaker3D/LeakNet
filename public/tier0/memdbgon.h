//========= Copyright © 1996-2003, Valve LLC, All rights reserved. ============
//
// Purpose: This header, which must be the final include in a .cpp (or .h) file,
// causes all crt methods to use debugging versions of the memory allocators.
// NOTE: Use memdbgoff.h to disable memory debugging.
//
// $NoKeywords: $
//=============================================================================

// SPECIAL NOTE! This file must *not* use include guards; we need to be able
// to include this potentially multiple times (since we can deactivate debugging
// by including memdbgoff.h)

// SPECIAL NOTE #2: This must be the final include in a .cpp or .h file!!!
#ifdef _DEBUG

#if defined( _WIN32 )
#include <tchar.h>
#elif defined( _LINUX )
#include <wchar.h>
#endif // _LINUX
#include <string.h>
#include <malloc.h>
#if defined( _WIN32 )
#include <crtdbg.h>
#elif defined( _LINUX )
#include "memalloc.h"
#define _NORMAL_BLOCK 1 // VXP: Whatever number it uses
#define _malloc_dbg( size, blockType, filename, linenumber ) malloc( size )
#define _realloc_dbg( userData, newSize, blockType, filename, linenumber ) realloc( userData, newSize )
#define _free_dbg( userData, blockType ) free( userData )
#define _expand_dbg( userData, newSize, blockType, filename, linenumber ) realloc( userData, newSize ) // VXP: TODO: Is it?
#define _msize_dbg( userData, blockType ) malloc_usable_size( userData )
#endif // _LINUX

#include "tier0/memdbgoff.h"

#define MEM_DEBUG_ON 1

#if defined( _WIN32 )
#undef malloc
#undef realloc
#undef calloc
#undef _expand
#undef free
#undef _msize

#define malloc(s)		_malloc_dbg(s, _NORMAL_BLOCK, __FILE__, __LINE__)
#define calloc(c, s)	_calloc_dbg(c, s, _NORMAL_BLOCK, __FILE__, __LINE__)
#define realloc(p, s)	_realloc_dbg(p, s, _NORMAL_BLOCK, __FILE__, __LINE__)
#define free(p)			_free_dbg(p, _NORMAL_BLOCK)
#define _msize(p)		_msize_dbg(p, _NORMAL_BLOCK)
#define _expand(p, s)	_expand_dbg(p, s, _NORMAL_BLOCK, __FILE__, __LINE__)
#elif defined( _LINUX )
inline void* operator new( size_t nSize, int blah, const char *pFileName, int nLine )
{
	return g_pMemAlloc->Alloc( nSize, pFileName, nLine );
}
inline void* operator new[]( size_t nSize, int blah, const char *pFileName, int nLine )
{
	return g_pMemAlloc->Alloc( nSize, pFileName, nLine );
}
#endif // _LINUX


#if defined(__AFX_H__) && defined(DEBUG_NEW)
	#define new DEBUG_NEW
#else
	#undef new
	#define MEMALL_DEBUG_NEW new(_NORMAL_BLOCK, __FILE__, __LINE__)
	#define new MEMALL_DEBUG_NEW
#endif

#undef _strdup
#undef strdup
#undef _wcsdup
#undef wcsup

#define _strdup(s) strdup_dbg(s, __FILE__, __LINE__)
#define strdup(s)  strdup_dbg(s, __FILE__, __LINE__)
#define _wcsdup(s) wcsdup_dbg(s, __FILE__, __LINE__)
#define wcsdup(s)  wcsdup_dbg(s, __FILE__, __LINE__)

// Make sure we don't define strdup twice
#ifndef MEM_DBG_DEFINED_STRDUP
#define MEM_DBG_DEFINED_STRDUP 1

inline char *strdup_dbg(const char *pString, const char *pFileName, unsigned nLine)
{
	char *pMemory;
	
	if (!pString)
		return NULL;
	
	if ((pMemory = (char *)_malloc_dbg(strlen(pString) + 1, _NORMAL_BLOCK, pFileName, nLine)) != NULL)
		return strcpy(pMemory, pString);
	
	return NULL;
}

inline wchar_t *wcsdup_dbg(const wchar_t *pString, const char *pFileName, unsigned nLine)
{
	wchar_t *pMemory;
	
	if (!pString)
		return NULL;
	
	if ((pMemory = (wchar_t *)_malloc_dbg((wcslen(pString) + 1) * sizeof(wchar_t), _NORMAL_BLOCK, pFileName, nLine)) != NULL)
		return wcscpy(pMemory, pString);
	
	return NULL;
}

#endif // DBMEM_DEFINED_STRDUP

#endif // _DEBUG
