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
	// Skip the control character
	msg->ReadByte();
	// Skip the return character
	msg->ReadByte();

	// Maybe masterserver is trying to tell us that we're having an old version of a client
	msg->Push();
	const char *str = msg->ReadString();
	msg->Pop();
	if ( !str && !str[0] ) // If server doesn't respond with at least OK string - fail anyways
	{
		return false;
	}

	if ( Q_strncmp( str, "outofdate", 9 ) == 0 )
	{
		Warning( "Your client is out-of-date!\r\n" );
		return false;
	}

	// Remainder of message length is 6 byte IP addresses + 3 dividers
	int nNumEntries = msg->GetCurSize() - msg->GetReadCount();
	Assert( !( nNumEntries % 6 ) );
	// Each address is 6 bytes long
	nNumEntries /= 6;

	int servertype = M2A_MASTERSERVERTYPE_AUTH; // Server list to write to

	while ( nNumEntries-- > 0 )
	{
	/*
		msg->PushSilent();
		if ( msg->ReadLong() == 0xffffffff ) // It's a divider
		{
			servertype++; // Pick the next type of servers
			continue;
		}
		msg->PopSilent();
	*/
		msg->Push();
		int divider = msg->ReadLong();
		msg->Pop();
		if ( divider == 0xffffffff ) // It's really a divider
		{
			servertype++; // Pick the next type of servers
			msg->ReadLong(); // Skip that bunch of bytes
			continue;
		}

		serveritem_t server;
		memset( &server, 0, sizeof( server ) );
		for ( int i = 0; i < 4; i++ )
		{
			server.ip[i] = msg->ReadByte();
		}
		server.port = msg->ReadShort();
		server.port = ( server.port & 0xff ) << 8 | ( server.port & 0xff00 ) >> 8;

		unsigned int serverID = 0;
		switch ( servertype )
		{
		case M2A_MASTERSERVERTYPE_AUTH:
			serverID = m_AuthServers.AddToTail( server );
			break;
		case M2A_MASTERSERVERTYPE_TITAN:
			serverID = m_TitanServers.AddToTail( server );
			break;
		case M2A_MASTERSERVERTYPE_MASTER:
			serverID = m_MasterServers.AddToTail( server );
			break;
		default:
			break;
		}
	}

	// VXP: TODO: Now do something with those servers, lol)

	return true;
}

