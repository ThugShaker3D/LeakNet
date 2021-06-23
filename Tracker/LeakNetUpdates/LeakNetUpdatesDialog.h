//========= Copyright © 2020, VXP, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//==================================================================

#ifndef LEAKNETUPDATESDIALOG_H
#define LEAKNETUPDATESDIALOG_H
#ifdef _WIN32
#pragma once
#endif

#include <vgui_controls/Frame.h>
#include <vgui_controls/PHandle.h>
#include <vgui_controls/Label.h>
#include <vgui_controls/HTML.h>

extern class IRunGameEngine* g_pRunGameEngine;

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
class CLeakNetUpdatesDialog : public vgui::Frame
{
	typedef vgui::Frame BaseClass;

public:
	// Construction/destruction
						CLeakNetUpdatesDialog( vgui::Panel* parent );
	virtual				~CLeakNetUpdatesDialog( void );

	// displays the dialog, moves it into focus, updates if it has to
	virtual void		Open( void );

private:
	vgui::Label *m_pTestLabel;
	vgui::HTML *m_pTestHTML;
};

#endif // LEAKNETUPDATESDIALOG_H