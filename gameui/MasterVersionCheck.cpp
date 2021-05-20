//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#include "MasterVersionCheck.h"

#include <vgui/IVGui.h>

//-----------------------------------------------------------------------------
// Purpose: Constructor
//-----------------------------------------------------------------------------
CMasterVersionChkMsgHandler::CMasterVersionChkMsgHandler( HANDLERTYPE type, void *typeinfo /*= NULL*/ )
	: CMsgHandler( type, typeinfo )
{
}

//-----------------------------------------------------------------------------
// Purpose: Process cracked message
//-----------------------------------------------------------------------------
bool CMasterVersionChkMsgHandler::Process( netadr_t *from, CMsgBuffer *msg )
{
#if 0
	// Skip the control character
	msg->ReadByte();
	// Skip the return character
	msg->ReadByte();

	// Get the batch ID
	int unique = msg->ReadLong();

	// Remainder of message length is 6 byte IP addresses
	int nNumAddresses =  msg->GetCurSize() - msg->GetReadCount();
	Assert( !( nNumAddresses % 6 ) );
	// Each address is 6 bytes long
	nNumAddresses /= 6;

	while (nNumAddresses-- > 0)
	{
		serveritem_t server;
		memset(&server, 0, sizeof(server));
		for (int i = 0; i < 4; i++)
		{
			server.ip[i] = msg->ReadByte();
		}
		server.port = msg->ReadShort();
		server.port = (server.port & 0xff) << 8 | (server.port & 0xff00) >> 8;
		server.received = 0;
		server.listEntryID = m_pGameList->GetInvalidServerListID();
		server.doNotRefresh = false;
		server.hadSuccessfulResponse = false;
		server.map[0] = 0;
		server.gameDir[0] = 0;

		m_pGameList->AddNewServer(server);
	}

	if (!unique)
	{
		m_pGameList->ListReceived(false, 0);
	}
	else
	{
		// wait until we've refreshed the list before getting next batch of servers
		m_pGameList->ListReceived(true, unique);
	}
#endif

	// VXP: We don't need to get Auth, Titan Dir and Masters servers yet... But maybe later

	// Skip the control character
	msg->ReadByte();
	// Skip the return character
	msg->ReadByte();

	// get response name
	const char *str = msg->ReadString();
	if ( !str || !str[0] )
		return false;

	if ( Q_strncmp( str, "outofdate", 9 ) == 0 )
	{
		Warning( "Your client is out-of-date!\r\n" );
		return false;
	}

	return true;
}

