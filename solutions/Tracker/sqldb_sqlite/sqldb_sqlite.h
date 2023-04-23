// sqldb_sqlite.h : main header file for the sqldb_sqlite DLL
//

#pragma once

#ifndef __AFXWIN_H__
	#error "include 'pch.h' before including this file for PCH"
#endif

#include "resource.h"		// main symbols


// CsqldbsqliteApp
// See sqldb_sqlite.cpp for the implementation of this class
//

class CsqldbsqliteApp : public CWinApp
{
public:
	CsqldbsqliteApp();

// Overrides
public:
	virtual BOOL InitInstance();

	DECLARE_MESSAGE_MAP()
};
