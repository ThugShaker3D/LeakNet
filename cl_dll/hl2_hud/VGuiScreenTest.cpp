//========= Copyright © 2021, VXP, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//==================================================================

#include "cbase.h"
#include "C_VGuiScreen.h"
#include "clientmode_hlnormal.h"
#include <vgui/IVGUI.h>
#include <vgui_controls/Controls.h>
#include <vgui_controls/Label.h>
#include <vgui_controls/HTML.h>

//-----------------------------------------------------------------------------
// Vgui screen test
//-----------------------------------------------------------------------------
class CVGuiScreenTest : public CVGuiScreenPanel
{
	DECLARE_CLASS( CVGuiScreenTest, CVGuiScreenPanel );

public:
	CVGuiScreenTest( vgui::Panel *parent, const char *panelName );

	virtual bool Init( KeyValues *pKeyValues, VGuiScreenInitData_t *pInitData );
	virtual void OnTick();
	virtual void OnCommand( const char *command );

private:
	vgui::Label *m_pTestLabel;
	vgui::HTML *m_pTestHTML;
};

static int iVGuiScreenTestHealth = 0;


//-----------------------------------------------------------------------------
// Standard VGUI panel for objects 
//-----------------------------------------------------------------------------
DECLARE_VGUI_SCREEN_FACTORY( CVGuiScreenTest, "vgui_test_screen" );

//-----------------------------------------------------------------------------
// Constructor: 
//-----------------------------------------------------------------------------
CVGuiScreenTest::CVGuiScreenTest( vgui::Panel *parent, const char *panelName )
	: BaseClass( parent, panelName )
//	: BaseClass( parent, panelName, vgui::scheme()->LoadSchemeFromFile( "scripts/screens/vgui_test_screen.res", "VGUIScreenTest" ) )
//	: BaseClass( parent, panelName, vgui::scheme()->GetDefaultScheme() )
{
	m_pTestLabel = new vgui::Label( this, "HealthReadout", "" );
	m_pTestHTML = new vgui::HTML( this, "HTMLTest" );

	m_pTestHTML->SetBounds( 40, 80, 300, 150 );
	m_pTestHTML->SetScrollbarsEnabled( true );
}

//-----------------------------------------------------------------------------
// Initialization 
//-----------------------------------------------------------------------------
bool CVGuiScreenTest::Init( KeyValues *pKeyValues, VGuiScreenInitData_t *pInitData )
{
	// Load all of the controls in
	if ( !BaseClass::Init( pKeyValues, pInitData ) )
		return false;

	// Make sure we get ticked...
	vgui::ivgui()->AddTickSignal( GetVPanel() );
	m_pTestHTML->StartAnimate( 200 );

	return true;
}

//-----------------------------------------------------------------------------
// Frame-based update
//-----------------------------------------------------------------------------
void CVGuiScreenTest::OnTick()
{
	BaseClass::OnTick();

	if ( !GetEntity() )
		return;

//	SetVisible( true );

	char buf[256];
	
	iVGuiScreenTestHealth++;
	if ( iVGuiScreenTestHealth > 100 )
		iVGuiScreenTestHealth = 0;

	Q_snprintf( buf, 256, "Health: %i\%", iVGuiScreenTestHealth );
	m_pTestLabel->SetText( buf );
}

//-----------------------------------------------------------------------------
// Button click handlers
//-----------------------------------------------------------------------------
void CVGuiScreenTest::OnCommand( const char *command )
{
	/*if ( !Q_strnicmp( command, "build", 5 ) )
	{
		int iButton;
		int nCount = sscanf( command, "build%d", &iButton );
		if ( nCount == 1 )
		{
			char szbuf[64];
			Q_snprintf( szbuf, sizeof( szbuf ), "buildvehicle %d %d", GetEntity()->entindex(), g_ValidVehicles[iButton] );
			engine->ClientCmd( szbuf );
			return;
		}
	}*/

	if ( Q_strnicmp( command, "MountButton", 11 ) == NULL )
	{
		char szbuf[64];
		Q_snprintf( szbuf, sizeof( szbuf ), "echo Hello!" );
		engine->ClientCmd( szbuf );
	//	DeactivateVguiScreen( GetEntity() );
	//	m_pTestHTML->OpenURL( "https://leaknet.tk/" );
	//	m_pTestHTML->OpenURL( "http://info.cern.ch/" );
		m_pTestHTML->OpenURL( "file:///C:\\htmltest.html" );
		return;
	}

	BaseClass::OnCommand( command );
}
