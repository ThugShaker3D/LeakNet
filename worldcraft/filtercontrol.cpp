//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#include "stdafx.h"
#include "Worldcraft.h"
#include "FilterControl.h"
#include "ControlBarIDs.h"
#include "MapWorld.h"
#include "GlobalFunctions.h"
#include "EditGroups.h"
#include "CustomMessages.h"
#include "VisGroup.h"

typedef struct
{
	CVisGroup *pGroup;
	CMapDoc *pDoc;
	SelectMode_t eSelectMode;
} MARKMEMBERSINFO;

BEGIN_MESSAGE_MAP(CFilterControl, CWorldcraftBar)
	ON_BN_CLICKED(IDC_EDITGROUPS, OnEditGroups)
	ON_BN_CLICKED(IDC_MARKMEMBERS, OnMarkMembers)
	ON_BN_CLICKED(IDC_SHOW_ALL, OnShowAllGroups)
	ON_UPDATE_COMMAND_UI(IDC_EDITGROUPS, UpdateControl)
	ON_UPDATE_COMMAND_UI(IDC_MARKMEMBERS, UpdateControl)
	ON_UPDATE_COMMAND_UI(IDC_SHOW_ALL, UpdateControl)
	
	ON_NOTIFY(NM_CLICK, 4221, OnTvnItemCheck)
	ON_NOTIFY(TCN_SELCHANGE, 4220, OnTcnSelchange)
	
	ON_WM_SIZE() // Layout handling
	ON_WM_ACTIVATE()
	ON_WM_SHOWWINDOW()
	ON_WM_WINDOWPOSCHANGED()
END_MESSAGE_MAP()

BOOL CFilterControl::Create(CWnd *pParentWnd)
{
	if(!CWorldcraftBar::Create(pParentWnd, IDD_FILTERCONTROL, CBRS_RIGHT, IDCB_FILTERCONTROL))
		return FALSE;

	SetWindowText("VisGroups");

	// Use Hardcoded IDs 4220 and 4221 directly matching .rc file
	m_TabCtrl.SubclassDlgItem(4220, this);
	m_TreeCtrl.SubclassDlgItem(4221, this);

	m_TabCtrl.InsertItem(0, "User");
	m_TabCtrl.InsertItem(1, "Auto");
	m_TabCtrl.SetCurSel(0);

	UpdateGroupList();
	
	bInitialized = TRUE;
	return TRUE;
}

//-----------------------------------------------------------------------------
// Dynamic Layout Resizing
//-----------------------------------------------------------------------------
void CFilterControl::OnSize(UINT nType, int cx, int cy)
{
	CWorldcraftBar::OnSize(nType, cx, cy);

	// Protect against calls before UI is created
	if (!m_TabCtrl.GetSafeHwnd() || !m_TreeCtrl.GetSafeHwnd())
		return;

	int padding = 4;
	int tabHeight = 22;
	int btnHeight = 24;
	int btnWidth = 45;

	// Place Tabs at top
	m_TabCtrl.MoveWindow(padding, padding, cx - (padding * 2), tabHeight);
	
	// Stretch Tree to fill middle
	m_TreeCtrl.MoveWindow(padding, padding + tabHeight, cx - (padding * 2), cy - (padding * 3) - tabHeight - btnHeight);

	// Place Buttons at bottom
	int bottomY = cy - btnHeight - padding;
	CWnd* pBtnShow = GetDlgItem(IDC_SHOW_ALL);
	CWnd* pBtnEdit = GetDlgItem(IDC_EDITGROUPS);
	CWnd* pBtnMark = GetDlgItem(IDC_MARKMEMBERS);

	// Math to center the three buttons nicely
	int startX = (cx - (btnWidth * 3) - (padding * 2)) / 2;
	if (startX < padding) startX = padding;

	if (pBtnShow) pBtnShow->MoveWindow(startX, bottomY, btnWidth, btnHeight);
	if (pBtnEdit) pBtnEdit->MoveWindow(startX + btnWidth + padding, bottomY, btnWidth, btnHeight);
	if (pBtnMark) pBtnMark->MoveWindow(startX + (btnWidth * 2) + (padding * 2), bottomY, btnWidth, btnHeight);
}

//-----------------------------------------------------------------------------
// Helper: Recursive Tree Population
//-----------------------------------------------------------------------------
static void AddGroupToTreeRecursive(CTreeCtrl &tree, CMapDoc *pDoc, CVisGroup *pGroup, HTREEITEM hParent)
{
	HTREEITEM hItem = tree.InsertItem(pGroup->GetName(), hParent);
	tree.SetItemData(hItem, pGroup->GetID());
	
	int nState = pGroup->IsVisible() ? 2 : 1; // 2=Checked, 1=Unchecked
	tree.SetItemState(hItem, INDEXTOSTATEIMAGEMASK(nState), TVIS_STATEIMAGEMASK);

	POSITION pos = pDoc->VisGroups_GetHeadPosition();
	while (pos)
	{
		CVisGroup *pCheck = pDoc->VisGroups_GetNext(pos);
		if (pCheck->GetParent() == pGroup)
		{
			AddGroupToTreeRecursive(tree, pDoc, pCheck, hItem);
		}
	}
	
	tree.Expand(hItem, TVE_EXPAND);
}

void CFilterControl::UpdateGroupList(void)
{
	CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
	if (!pDoc || !m_TreeCtrl.GetSafeHwnd()) return;

	m_TreeCtrl.SetRedraw(FALSE);
	m_TreeCtrl.DeleteAllItems();

	int iTab = m_TabCtrl.GetCurSel(); 

	POSITION pos = pDoc->VisGroups_GetHeadPosition();
	while (pos)
	{
		CVisGroup *pGroup = pDoc->VisGroups_GetNext(pos);
		bool bIsAuto = pGroup->IsAuto();

		if (pGroup->GetParent() == NULL)
		{
			if ((iTab == 0 && !bIsAuto) || (iTab == 1 && bIsAuto))
			{
				AddGroupToTreeRecursive(m_TreeCtrl, pDoc, pGroup, TVI_ROOT);
			}
		}
	}

	m_TreeCtrl.SetRedraw(TRUE);
	m_TreeCtrl.Invalidate();
}

void CFilterControl::OnTcnSelchange(NMHDR *pNMHDR, LRESULT *pResult)
{
	UpdateGroupList();
	*pResult = 0;
}

//-----------------------------------------------------------------------------
// Reliable Checkbox Toggling
//-----------------------------------------------------------------------------
void CFilterControl::OnTvnItemCheck(NMHDR *pNMHDR, LRESULT *pResult)
{
	*pResult = 0;

	CPoint pt;
	GetCursorPos(&pt);
	m_TreeCtrl.ScreenToClient(&pt);

	UINT uFlags;
	HTREEITEM hItem = m_TreeCtrl.HitTest(pt, &uFlags);

	if (hItem && (uFlags & TVHT_ONITEMSTATEICON))
	{
		DWORD id = m_TreeCtrl.GetItemData(hItem);
		CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
		
		if (pDoc && id != 0)
		{
			CVisGroup *pGroup = pDoc->VisGroups_GroupForID(id);
			if (pGroup)
			{
				// Toggle
				bool bNewState = !pGroup->IsVisible();
				pGroup->SetVisible(bNewState);

				// Force refresh tree visually to reflect children unchecking
				UpdateGroupList();
				
				pDoc->UpdateVisibilityAll();
				pDoc->SetModifiedFlag();
			}
		}
		*pResult = 1; // Handled!
	}
}

//-----------------------------------------------------------------------------
// Button Callbacks & State Handlers
//-----------------------------------------------------------------------------
static BOOL MarkMembersOfGroup(CMapClass *pObject, MARKMEMBERSINFO *pInfo)
{
	// In retail Hammer, Mark selects children too. For now we use direct membership
	if (pObject->GetVisGroup() == pInfo->pGroup)
	{
		if (!pObject->IsVisible()) return(TRUE);
		CMapClass *pSelectObject = pObject->PrepareSelection(pInfo->eSelectMode);
		if (pSelectObject) pInfo->pDoc->SelectObject(pSelectObject, CMapDoc::scSelect);
	}
	return(TRUE);
}

void CFilterControl::OnMarkMembers(void)
{
	CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
	if (!pDoc) return;

	HTREEITEM hItem = m_TreeCtrl.GetSelectedItem();
	if (!hItem) return;

	DWORD id = m_TreeCtrl.GetItemData(hItem);
	if (id == 0) return;

	CVisGroup *pGroup = pDoc->VisGroups_GroupForID(id);
	if (!pGroup) return;

	MARKMEMBERSINFO info;
	info.pGroup = pGroup; info.pDoc = pDoc; info.eSelectMode = pDoc->Selection_GetMode();
	
	pDoc->SelectObject(NULL, CMapDoc::scClear);
	CMapWorld *pWorld = pDoc->GetMapWorld();
	pWorld->EnumChildren((ENUMMAPCHILDRENPROC)MarkMembersOfGroup, (DWORD)&info);
	pDoc->SelectObject(NULL, CMapDoc::scUpdateDisplay);
}

void CFilterControl::OnEditGroups(void)
{
	CEditGroups dlg;
	dlg.DoModal();

	CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
	if (pDoc)
	{
		pDoc->SetModifiedFlag();
		pDoc->UpdateAutoVisGroups(); 
	}
	UpdateGroupList();
}

void CFilterControl::OnShowAllGroups(void)
{
	CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
	if (pDoc)
	{
		POSITION pos = pDoc->VisGroups_GetHeadPosition();
		while (pos)
		{
			CVisGroup *pGroup = pDoc->VisGroups_GetNext(pos);
			pGroup->SetVisible(true);
		}
		pDoc->UpdateVisibilityAll();
		UpdateGroupList();
	}
}

void CFilterControl::UpdateControl(CCmdUI *pCmdUI) { pCmdUI->Enable(GetActiveWorld() ? TRUE : FALSE); }
void CFilterControl::OnUpdateCmdUI(CFrameWnd* pTarget, BOOL bDisableIfNoHndler) { UpdateDialogControls(pTarget, FALSE); }
void CFilterControl::OnWindowPosChanged(WINDOWPOS *pPos) { if (bInitialized && pPos->flags & SWP_SHOWWINDOW) UpdateGroupList(); CWorldcraftBar::OnWindowPosChanged(pPos); }
void CFilterControl::OnShowWindow(BOOL bShow, UINT nStatus) { if (bShow) UpdateGroupList(); CWorldcraftBar::OnShowWindow(bShow, nStatus); }
void CFilterControl::OnActivate(UINT nState, CWnd* pWnd, BOOL bMinimized) { if(nState == WA_ACTIVE) UpdateGroupList(); CWorldcraftBar::OnActivate(nState, pWnd, bMinimized); }