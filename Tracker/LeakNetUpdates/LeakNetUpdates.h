//========= Copyright © 2020, VXP, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//==================================================================

#ifndef LEAKNETUPDATES_H
#define LEAKNETUPDATES_H
#ifdef _WIN32
#pragma once
#endif

#include "IVGuiModule.h"

#include <vgui_controls/PHandle.h>

class CLeakNetUpdatesDialog;

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
class CLeakNetUpdates : public IVGuiModule
{
public:
	CLeakNetUpdates();
	~CLeakNetUpdates();

	// IVGui module implementation
	virtual bool Initialize( CreateInterfaceFn* factorylist, int numFactories );
	virtual bool PostInitialize( CreateInterfaceFn* modules, int factoryCount );
	virtual bool Activate();
	virtual bool IsValid();
	virtual void Deactivate();
	virtual void Reactivate();
	virtual void Shutdown();
	virtual vgui::VPANEL GetPanel();
	virtual void SetParent( vgui::VPANEL parent );

private:
	vgui::DHANDLE<CLeakNetUpdatesDialog> m_hUpdatesDlg;
};

#endif // LEAKNETUPDATES_H







