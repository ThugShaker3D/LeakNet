//========= Copyright © 2020, VXP, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//==================================================================

#include "LeakNetUpdates.h"
#include "LeakNetUpdatesDialog.h"
#include "IRunGameEngine.h"

#include <vgui/ILocalize.h>
#include <vgui/IPanel.h>
#include <vgui/IVGui.h>
#include <KeyValues.h>

// Expose the interfaces
CLeakNetUpdates g_LeakNetUpdatesSingleton;
EXPOSE_SINGLE_INTERFACE_GLOBALVAR( CLeakNetUpdates, IVGuiModule, "VGuiModuleLeakNetUpdates001", g_LeakNetUpdatesSingleton );

IRunGameEngine* g_pRunGameEngine = NULL;

//-----------------------------------------------------------------------------
// Purpose: Constructor
//-----------------------------------------------------------------------------
CLeakNetUpdates::CLeakNetUpdates()
{
}

//-----------------------------------------------------------------------------
// Purpose: Destructor
//-----------------------------------------------------------------------------
CLeakNetUpdates::~CLeakNetUpdates()
{
}

//-----------------------------------------------------------------------------
// Purpose: links to vgui and engine interfaces
//-----------------------------------------------------------------------------
bool CLeakNetUpdates::Initialize( CreateInterfaceFn* factorylist, int factoryCount )
{
	g_pRunGameEngine = NULL;

	for ( int i = 0; i < factoryCount; i++ )
	{
		if ( !g_pRunGameEngine )
		{
			g_pRunGameEngine = (IRunGameEngine*)(factorylist[i])(RUNGAMEENGINE_INTERFACE_VERSION, NULL);
		}
	}

	// load the vgui interfaces
	if ( vgui::VGui_InitInterfacesList( "LeakNetUpdates", factorylist, factoryCount ) )
	{
		// load localization file
		vgui::localize()->AddFile( vgui::filesystem(), "leaknet/leaknetupdates_%language%.txt" );
		return true;
	}

	return false;
}

//-----------------------------------------------------------------------------
// Purpose: links to other modules interfaces (tracker)
//-----------------------------------------------------------------------------
bool CLeakNetUpdates::PostInitialize( CreateInterfaceFn* modules, int factoryCount )
{
	// find the interfaces we need
	for ( int i = 0; i < factoryCount; i++ )
	{
		if ( !g_pRunGameEngine )
		{
			g_pRunGameEngine = (IRunGameEngine*)(modules[i])(RUNGAMEENGINE_INTERFACE_VERSION, NULL);
		}
	}

	if ( !m_hUpdatesDlg.Get() )
	{
		m_hUpdatesDlg = new CLeakNetUpdatesDialog( NULL ); // SetParent() call below fills this in
		//m_hUpdatesDlg->Initialize();
		m_hUpdatesDlg->SetTitle( "Updates", true );
	}
	m_hUpdatesDlg->SetVisible( false );

	return g_pRunGameEngine;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
bool CLeakNetUpdates::Activate()
{
	m_hUpdatesDlg->Open();
	return true;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
bool CLeakNetUpdates::IsValid()
{
	return g_pRunGameEngine;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CLeakNetUpdates::Deactivate()
{
	if ( m_hUpdatesDlg.Get() )
	{
		// Do something
	}
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CLeakNetUpdates::Reactivate()
{
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CLeakNetUpdates::Shutdown()
{
	if ( m_hUpdatesDlg.Get() )
	{
		m_hUpdatesDlg->Close();
		m_hUpdatesDlg->MarkForDeletion();
	}
}

//-----------------------------------------------------------------------------
// Purpose: returns direct handle to main dialog
//-----------------------------------------------------------------------------
vgui::VPANEL CLeakNetUpdates::GetPanel()
{
	return m_hUpdatesDlg.Get() ? m_hUpdatesDlg->GetVPanel() : NULL;
}

//-----------------------------------------------------------------------------
// Purpose: sets the parent panel of the main module panel
//-----------------------------------------------------------------------------
void CLeakNetUpdates::SetParent( vgui::VPANEL parent )
{
	if ( m_hUpdatesDlg.Get() )
	{
		m_hUpdatesDlg->SetParent( parent );
	}
}






