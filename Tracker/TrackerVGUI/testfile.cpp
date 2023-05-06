#include "interface.h"
#include "..\..\tracker\common\winlite.h"
#include <VGUI/VGui.h>
#include <vgui_controls/Controls.h>
#include <vgui_controls/Panel.h>
#include <VGUI/IScheme.h>
#include <VGUI/ISurface.h>
#include <VGUI/ILocalize.h>
#include <VGUI/IVGui.h>
#include "filesystem.h"

#include <stdio.h>

#include "TrackerDialog.h"
#include "Tracker.h"

//-----------------------------------------------------------------------------
// Purpose: Entry point
//			loads interfaces and initializes dialog
//-----------------------------------------------------------------------------
int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR lpCmdLine, int nCmdShow)
{
	// Load vgui
	CSysModule *vguiModule = Sys_LoadModule("bin/vgui2.dll");
	if (!vguiModule)
	{
		vguiModule = Sys_LoadModule("vgui2.dll");
	}

	CreateInterfaceFn vguiFactory = Sys_GetFactory(vguiModule);
	if (!vguiFactory)
	{
		printf("Fatal error: Could not load vgui2.dll\n");
		return 2;
	}	  

	CSysModule *filesystemModule = Sys_LoadModule("bin/filesystem_stdio.dll");
	if (!filesystemModule)
	{
		filesystemModule = Sys_LoadModule("filesystem_stdio.dll");
	}

	CreateInterfaceFn filesystemFactory = Sys_GetFactory(filesystemModule);
	if (!filesystemFactory)
	{
		printf("Fatal error: Could not load bin/filesystem_stdio.dll\n");
		return 2;
	}	  

	// Initialize interfaces
	CreateInterfaceFn factories[2];
	factories[0] = vguiFactory;
	factories[1] = filesystemFactory;

	if (!vgui::VGui_InitInterfacesList("TrackerVGUI", factories, 2))
	{
		printf("Fatal error: Could not initalize vgui2.dll\n");
		return 3;
	}
	
	// In order to load resource files the file must be in your vgui filesystem path.
//	vgui::filesystem()->AddSearchPath("../hl2/", "GAME");
	vgui::filesystem()->AddSearchPath("../platform/", "PLATFORM");

	// Init the surface
	vgui::surface()->Init();

	// Load the scheme
	if (!vgui::scheme()->LoadSchemeFromFile("Resource/TrackerScheme.res", "TrackerScheme"))
		return 1;

	// localization
	vgui::localize()->AddFile(vgui::filesystem(), "Resource/platform_english.txt");
	vgui::localize()->AddFile(vgui::filesystem(), "Resource/vgui_english.txt");
	vgui::localize()->AddFile(vgui::filesystem(), "friends/trackerui_english.txt");

	// Make a embedded panel
	vgui::Panel *panel = new vgui::Panel(NULL, "TopPanel");
	vgui::surface()->SetEmbeddedPanel( panel->GetVPanel() );

	// Start vgui
	vgui::ivgui()->Start();

	// Add our main window
//	CControlCatalog *panelZoo = new CControlCatalog();
//	panelZoo->Activate();
	CTrackerDialog* trackerDialog = new CTrackerDialog;
	
	trackerDialog->SetTitle("#TrackerUI_Friends_Title", true);
	trackerDialog->MakePopup();

	if (trackerDialog->Start())
	{
		trackerDialog->SetVisible(false);
	}

	Tracker_SetStandaloneMode(false);

	CTrackerDialog::GetInstance()->Activate();

	// Run app frame loop
	while (vgui::ivgui()->IsRunning())
	{
		vgui::ivgui()->RunFrame();
	}

	// Shutdown
	CTrackerDialog::GetInstance()->ShutdownUI();
	CTrackerDialog::GetInstance()->Shutdown();
	CTrackerDialog::GetInstance()->MarkForDeletion();
	vgui::surface()->Shutdown();

//	delete panelZoo;
	delete trackerDialog;
//	delete panel;

	Sys_UnloadModule(vguiModule);
	return 1;
}






