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
};

#endif // LEAKNETUPDATESDIALOG_H