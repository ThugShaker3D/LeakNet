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
	SetMinimumSize( 564, 384 );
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
}
