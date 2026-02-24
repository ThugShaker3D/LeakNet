#pragma once
#include "discord_rpc.h" // You need this file from Discord SDK
#include <time.h>
#include <string.h>
#include <stdio.h>

class CDiscordManager
{
public:
	static void Init()
	{
		DiscordEventHandlers handlers;
		memset(&handlers, 0, sizeof(handlers));
		Discord_Initialize("1474467833487560724", &handlers, 1, NULL);
	}

	static void Update(const char* state, const char* details)
	{
		DiscordRichPresence presence;
		memset(&presence, 0, sizeof(presence));
		
		presence.state = state;
		presence.details = details;
		presence.largeImageKey = "hammer_icon"; // Needs to be uploaded to Discord Dev Portal
		presence.largeImageText = "Valve Hammer Editor (LeakNet)";
		presence.startTimestamp = m_startTime;
		
		Discord_UpdatePresence(&presence);
	}

	static void Shutdown()
	{
		Discord_Shutdown();
	}

	static void RunCallbacks()
	{
		Discord_RunCallbacks();
	}

	static void SetStartTime()
	{
		m_startTime = time(0);
	}

private:
	static long long m_startTime;
};

// Initialize static member
long long CDiscordManager::m_startTime = 0;