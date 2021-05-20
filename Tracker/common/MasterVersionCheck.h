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
#include "server.h"

#define M2A_MASTERSERVERTYPE_AUTH 0
#define M2A_MASTERSERVERTYPE_TITAN 1
#define M2A_MASTERSERVERTYPE_MASTER 2

//-----------------------------------------------------------------------------
// Purpose: Socket handler for lan broadcast pings
//-----------------------------------------------------------------------------
class CMasterVersionChkMsgHandler : public CMsgHandler
{
public:
	CMasterVersionChkMsgHandler( HANDLERTYPE type, void *typeinfo = NULL );

	virtual bool Process( netadr_t *from, CMsgBuffer *msg );

private:
	CUtlVector<serveritem_t> m_AuthServers;
	CUtlVector<serveritem_t> m_TitanServers;
	CUtlVector<serveritem_t> m_MasterServers;
};



#endif // MASTERVERSIONCHECK_H
