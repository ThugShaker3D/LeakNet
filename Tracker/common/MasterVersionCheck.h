//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#ifndef MASTERVERSIONCHECK_H
#define MASTERVERSIONCHECK_H
#ifdef _WIN32
#pragma once
#endif

#include "Socket.h"

//-----------------------------------------------------------------------------
// Purpose: Socket handler for lan broadcast pings
//-----------------------------------------------------------------------------
class CMasterVersionChkMsgHandler : public CMsgHandler
{
public:
	CMasterVersionChkMsgHandler( HANDLERTYPE type, void *typeinfo = NULL );

	virtual bool Process( netadr_t *from, CMsgBuffer *msg );

private:
//	IGameList *m_pGameList;
};



#endif // MASTERVERSIONCHECK_H
