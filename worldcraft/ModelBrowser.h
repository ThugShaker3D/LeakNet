//========= Copyright © 1996-2026, Valve Corporation, FILipKOS_Gacha, All rights reserved. ============
//
// Purpose: Implementation of the new Model Browser
//
//=============================================================================

#ifndef MODELBROWSER_H
#define MODELBROWSER_H
#pragma once

#include "resource.h" 
#include "afxcmn.h"

// Forward declarations
class StudioModel;
class CRender3D;

class CModelBrowser : public CDialog
{
public:
	CModelBrowser(CWnd* pParent = NULL);
	virtual ~CModelBrowser();

	void SetInitialModel(const char *pszModelName);
	void GetSelectedModel(char *pszName, int nMaxLen);

	enum { IDD = IDD_MODEL_BROWSER };

protected:
	virtual void DoDataExchange(CDataExchange* pDX);
	virtual BOOL OnInitDialog();
	virtual void OnOK();
	
	// Layout
	afx_msg void OnSize(UINT nType, int cx, int cy);
	
	// Logic
	afx_msg void OnFilterChange();
	afx_msg void OnTreeSelChanged(NMHDR* pNMHDR, LRESULT* pResult);
	afx_msg void OnListSelChanged(NMHDR* pNMHDR, LRESULT* pResult);
	afx_msg void OnListDblClick(NMHDR* pNMHDR, LRESULT* pResult);
	afx_msg void OnPaint();
	
	// Input (Rotation, Zoom, Skins)
	afx_msg void OnMouseMove(UINT nFlags, CPoint point);
	afx_msg void OnLButtonDown(UINT nFlags, CPoint point);
	afx_msg void OnLButtonUp(UINT nFlags, CPoint point);
	
	// New Input Handlers
	afx_msg void OnRButtonDown(UINT nFlags, CPoint point); 
	afx_msg BOOL OnMouseWheel(UINT nFlags, short zDelta, CPoint point); 

	DECLARE_MESSAGE_MAP()

private:
	// Helpers
	void RefreshTree();
	void PopulateTree(const char *pszRoot, HTREEITEM hParent);
	void RefreshList(const char *pszPath);
	void UpdatePreview();
	void Draw3DPreview();
	void DetectModelType(const char* fullPath);
	bool m_bRenderInitialized;
	
	// UI Controls
	CTreeCtrl m_TreeFolder;
	CListCtrl m_ListModels;
	CEdit m_FilterEdit;
	CStatic m_PreviewBox;
	
	// Data
	CString m_strSelectedModel;
	CString m_strCurrentFolder;

	// 3D Rendering Data
	CRender3D *m_pRender;
	StudioModel *m_pPreviewModel;
	
	// Camera / View Variables
	float m_fPreviewPitch;
	float m_fPreviewYaw;
	
	// Zoom & Input vars
	float m_fZoom;           
	CPoint m_ptLastMouse;
	bool m_bDragging;

	// Skin Support vars
	int m_nSkin;            // Current Skin Index
	int m_nSkinCount;       // Total Skins

	// Info
	CString m_strModelInfo; 
	CString m_strSkinInfo;
};

#endif // MODELBROWSER_H