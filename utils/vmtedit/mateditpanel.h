//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#ifndef MATEDITPANEL_H
#define MATEDITPANEL_H

#ifdef _WIN32
#pragma once
#endif

#include "materialsystem/IMaterial.h"
#include "vgui_controls/Panel.h"
#include "vgui_controls/Frame.h"
#include "materialsystem/IMesh.h"
#include "UtlSymbol.h"

//namespace vgui
//{
//	class Panel;
//}





//-----------------------------------------------------------------------------
// Material Viewer Panel
//-----------------------------------------------------------------------------
class CMaterialViewPanel : public vgui::Panel
{
	typedef vgui::Panel BaseClass;
public:
	// constructor, destructor
	CMaterialViewPanel( vgui::Panel *pParent, const char *pName );
	virtual ~CMaterialViewPanel();

	// Set the material to draw
	void SetMaterial( IMaterial *pMaterial );

	// Set rendering mode (stretch to full screen, or use actual size)
	void RenderUsingActualSize( bool bEnable );

	// performs the layout
	virtual void PerformLayout();

	// paint it!
	virtual void Paint();

	virtual void	ApplySchemeSettings( vgui::IScheme *pScheme );

private:
	// paint it stretched to the window size
	void DrawStretchedToPanel( CMeshBuilder &meshBuilder );

	// paint it actual size
	void DrawActualSize( CMeshBuilder &meshBuilder );

private:
	// The material to draw
	IMaterial *m_pMaterial;

	// Are we using actual size or not?
	bool m_bUseActualSize;

	// Scroll bars
	vgui::ScrollBar *m_pHorizontalBar;
	vgui::ScrollBar *m_pVerticalBar;

	// The viewable size
	int	m_iViewableWidth;
	int m_iViewableHeight;
};

//-----------------------------------------------------------------------------
// main editor panel
//-----------------------------------------------------------------------------
class CMaterialEditorPanel : public vgui::Panel
{
public:
	CMaterialEditorPanel( vgui::Panel *pParent );

	// performs the layout
	virtual void PerformLayout();

	// Creates a new material to edit
	void NewMaterial();

	// Opens a particular material...
	void OpenMaterial( const char *pMaterialName );

private:
	// Sets up the shader listbox
	void PopulateShaderList();

	// Sets up the shader param editbox
	void PopulateShaderParameters();

	// Begin editing a particular material
	void BeginEditingMaterial( const char *pMaterialName, IMaterial *pMaterial );

	// Used to save dirty materials, returns false
	// if we should abort the operation that forced us to want to save
	// (like creating a new material, etc.)
	bool SaveDirtyMaterial();

	// Changes the shader associated with the current material
	void OnShaderSelected( const char *pShaderName );

private:
	// Child panels
	CMaterialViewPanel *m_pMaterialViewer;
	vgui::Label *m_pTitleLabel;
	vgui::ComboBox *m_pShaderList;
	vgui::PanelListPanel *m_pEditorPanel;

	// Name of the material being edited...
	CUtlSymbol m_EditedMaterial;

	// The shader index
	int	m_nShaderIndex;

	// Pointer to the material being edited...
	IMaterial *m_pMaterial;

	// Has the material been changed?
	bool m_bMaterialDirty;

	DECLARE_PANELMAP();
};


//-----------------------------------------------------------------------------
// main editor panel
//-----------------------------------------------------------------------------
class CVMTEditPanel : public vgui::Frame
{
public:
	CVMTEditPanel();

	// Resize this panel to match its parent
	virtual void PerformLayout();

private:
	vgui::MenuBar *m_pMenuBar;

	// FIXME: Is there a better way?
	// A panel that represents all area under the menu bar
	vgui::Panel *m_pClientArea;

	// Maintains various important configuration state
//	CUtlSymbol	m_RootPath;
//	CUtlSymbol	m_ModPath;

	CMaterialEditorPanel *m_pMatEditPanel;
};


// add our main window
vgui::Panel *CreateVMTEditPanel();
CMaterialEditorPanel *CreateMaterialEditorPanel( vgui::Panel *pParent );

#endif // MATEDITPANEL_H
