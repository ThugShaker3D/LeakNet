//========= Copyright © 2020, VXP, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//==================================================================

// base vgui interfaces
#include <vgui/IInput.h>
#include <vgui/ISurface.h>
#include <vgui/IScheme.h>
#include <vgui/IVGui.h>
#include <KeyValues.h>
#include <vgui/MouseCode.h>
#include "FileSystem.h"

// vgui controls
#include <vgui_controls/Frame.h>
#include <vgui_controls/Panel.h>

#include "LeakNetUpdatesDialog.h"

using namespace vgui;

//-----------------------------------------------------------------------------
// Purpose: Constructor
//-----------------------------------------------------------------------------
CLeakNetUpdatesDialog::CLeakNetUpdatesDialog( vgui::Panel* parent ) : Frame( parent, "CLeakNetUpdatesDialog" )
{
//	SetPos( 0, 0 );
//	SetMinimumSize( 564, 384 );
//	LoadControlSettings( "LeakNet/LeakNetUpdatesDialog.res", "PLATFORM" );
	LoadControlSettings( "scripts/screens/vgui_test_screen.res", "GAME" );

	m_pTestLabel = new vgui::Label( this, "HealthReadout", "" );
	m_pTestHTML = new vgui::HTML( this, "HTMLTest" );

	m_pTestHTML->SetBounds( 40, 80, 300, 150 );
	m_pTestHTML->SetScrollbarsEnabled( true );
}

CLeakNetUpdatesDialog::~CLeakNetUpdatesDialog( void )
{
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CLeakNetUpdatesDialog::Open( void )
{
	surface()->SetMinimized( GetVPanel(), false );
	SetVisible( true );
	RequestFocus();
	MoveToFront();

	m_pTestHTML->StartAnimate( 200 );
	m_pTestHTML->OpenURL( "file:///C:\\htmltest.html" );
}
