//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#ifndef FILTERCONTROL_H
#define FILTERCONTROL_H
#pragma once


#include "resource.h"
#include "GroupList.h"
#include "WorldcraftBar.h"
#include "afxcmn.h"


class CFilterControl : public CWorldcraftBar
{
public:
	CFilterControl() : CWorldcraftBar() { bInitialized = FALSE; }
	BOOL Create(CWnd *pParentWnd);
	void UpdateGroupList();
	virtual void OnUpdateCmdUI(CFrameWnd* pTarget, BOOL bDisableIfNoHndler);

private:
	enum { IDD = IDD_FILTERCONTROL };

	BOOL bInitialized;

protected:
	afx_msg void OnEditGroups();
	afx_msg void OnMarkMembers();
	afx_msg void UpdateControl(CCmdUI *);
	afx_msg void OnActivate(UINT nState, CWnd*, BOOL);
	afx_msg void OnShowWindow(BOOL bShow, UINT nStatus);
	afx_msg void OnWindowPosChanged(WINDOWPOS *pPos);
	afx_msg void OnShowAllGroups(void);
	
	afx_msg void OnSize(UINT nType, int cx, int cy);
	
	CTabCtrl m_TabCtrl;
	CTreeCtrl m_TreeCtrl;

	// Track the strict root categories
	HTREEITEM m_hWorldDetail;
	HTREEITEM m_hEntities;
	HTREEITEM m_hToolBrushes;
	
	afx_msg void OnTvnItemCheck(NMHDR *pNMHDR, LRESULT *pResult);
	afx_msg void OnTcnSelchange(NMHDR *pNMHDR, LRESULT *pResult);

	DECLARE_MESSAGE_MAP()
};


#endif // FILTERCONTROL_H
