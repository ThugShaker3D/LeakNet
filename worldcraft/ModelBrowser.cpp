//========= Copyright © 1996-2026, Valve Corporation, FILipKOS_Gacha, All rights reserved. ============
//
// Purpose: Implementation of the new Model Browser
//
//=============================================================================

#include "stdafx.h"
#include <io.h> 

#include "Worldcraft.h"
#include "ModelBrowser.h"
#include "MapDoc.h"
#include "GlobalFunctions.h"
#include "HelperFactory.h" 
#include "MapStudioModel.h"
#include "StudioModel.h"   
#include "Render3D.h"       
#include "Camera.h"         

#ifdef _DEBUG
#define new DEBUG_NEW
#undef THIS_FILE
static char THIS_FILE[] = __FILE__;
#endif

//-----------------------------------------------------------------------------
// Constructor
//-----------------------------------------------------------------------------
CModelBrowser::CModelBrowser(CWnd* pParent /*=NULL*/)
	: CDialog(CModelBrowser::IDD, pParent)
{
	m_strSelectedModel = "";
	m_pPreviewModel = NULL;
	m_pRender = NULL; 
	m_fPreviewYaw = 45.0f;
	m_fPreviewPitch = 20.0f;
	m_bDragging = false;
	
	m_fZoom = 1.0f;
	m_nSkin = 0;
	m_nSkinCount = 0;

	m_strModelInfo = "No Model Selected";
	m_strSkinInfo = "";
}

CModelBrowser::~CModelBrowser()
{
	if (m_pRender)
	{
		m_pRender->ShutDown();
		delete m_pRender;
		m_pRender = NULL;
	}

	if (m_pPreviewModel)
	{
		CStudioModelCache::Release((StudioModel*)m_pPreviewModel); 
		m_pPreviewModel = NULL;
	}
}

void CModelBrowser::DoDataExchange(CDataExchange* pDX)
{
	CDialog::DoDataExchange(pDX);
	DDX_Control(pDX, IDC_MODEL_TREE, m_TreeFolder);
	DDX_Control(pDX, IDC_MODEL_LIST, m_ListModels);
	DDX_Control(pDX, IDC_MODEL_FILTER, m_FilterEdit);
	DDX_Control(pDX, IDC_MODEL_PREVIEW, m_PreviewBox);
}

BEGIN_MESSAGE_MAP(CModelBrowser, CDialog)
	ON_WM_SIZE()
	ON_WM_PAINT()
	ON_WM_MOUSEMOVE()
	ON_WM_LBUTTONDOWN()
	ON_WM_LBUTTONUP()
	ON_WM_RBUTTONDOWN()
	ON_WM_MOUSEWHEEL()
	ON_EN_CHANGE(IDC_MODEL_FILTER, OnFilterChange)
	ON_NOTIFY(TVN_SELCHANGED, IDC_MODEL_TREE, OnTreeSelChanged)
	ON_NOTIFY(LVN_ITEMCHANGED, IDC_MODEL_LIST, OnListSelChanged)
	ON_NOTIFY(NM_DBLCLK, IDC_MODEL_LIST, OnListDblClick)
END_MESSAGE_MAP()

//-----------------------------------------------------------------------------
// Initialization
//-----------------------------------------------------------------------------
BOOL CModelBrowser::OnInitDialog()
{
	CDialog::OnInitDialog();

	m_ListModels.InsertColumn(0, "Model Name", LVCFMT_LEFT, 200);

	CMapDoc *pDoc = CMapDoc::GetActiveMapDoc();
	if (pDoc)
	{
		m_pRender = CreateRender3D(Render3DTypeMaterialSystem);
		if (m_pRender)
		{
			// Initialize immediately using Active Doc.
			// This works as long as the window handle is valid (which it is here).
			m_pRender->Initialize(m_PreviewBox.m_hWnd, pDoc);
			m_pRender->SetRenderMode(RENDER_MODE_TEXTURED);
		}
	}

	RefreshTree();

	return TRUE;
}

//-----------------------------------------------------------------------------
// Layout (Reverted to Safe/Basic)
//-----------------------------------------------------------------------------
void CModelBrowser::OnSize(UINT nType, int cx, int cy)
{
	CDialog::OnSize(nType, cx, cy);
	// Logic disabled to prevent calculation crashes.
}

// Helper - Checks if a folder already exists in the tree to prevent duplicates when merging Mod & Base folders
static HTREEITEM FindChildFolder(CTreeCtrl& tree, HTREEITEM hParent, const char* name)
{
	HTREEITEM hChild = tree.GetChildItem(hParent);
	while (hChild)
	{
		if (!tree.GetItemText(hChild).CompareNoCase(name)) return hChild;
		hChild = tree.GetNextSiblingItem(hChild);
	}
	return NULL;
}

//-----------------------------------------------------------------------------
// Tree Logic // Filip: This should fix an error with Hammer not showing custom contents.
//-----------------------------------------------------------------------------
void CModelBrowser::RefreshTree()
{
	m_TreeFolder.DeleteAllItems();
	HTREEITEM hRoot = m_TreeFolder.InsertItem("models", TVI_ROOT);
	
	char szModDir[MAX_PATH];
	APP()->GetDirectory(DIR_MOD, szModDir);
	if (szModDir[0]) 
	{
		CString strStartPath = CString(szModDir) + "models";
		PopulateTree(strStartPath, hRoot);
	}

	char szGameDir[MAX_PATH];
	APP()->GetDirectory(DIR_GAME, szGameDir);
	if (szGameDir[0]) 
	{
		CString strStartPath = CString(szGameDir) + "models";
		PopulateTree(strStartPath, hRoot);
	}

	m_TreeFolder.Expand(hRoot, TVE_EXPAND);
}

void CModelBrowser::PopulateTree(const char *pszRoot, HTREEITEM hParent)
{
	CFileFind finder;
	CString strWildcard = CString(pszRoot) + "\\*.*";
	BOOL bWorking = finder.FindFile(strWildcard);
	while (bWorking)
	{
		bWorking = finder.FindNextFile();
		if (finder.IsDots()) continue;
		
		if (finder.IsDirectory())
		{
			// Check if we already added this folder (e.g. "props_c17" from the Mod dir)
			// so we don't list it twice when scanning the Base dir.
			HTREEITEM hItem = FindChildFolder(m_TreeFolder, hParent, finder.GetFileName());
			if (!hItem)
			{
				hItem = m_TreeFolder.InsertItem(finder.GetFileName(), hParent);
			}
			PopulateTree(finder.GetFilePath(), hItem);
		}
	}
	finder.Close();
}

void CModelBrowser::OnTreeSelChanged(NMHDR* pNMHDR, LRESULT* pResult)
{
	HTREEITEM hItem = m_TreeFolder.GetSelectedItem();
	if (!hItem) return;

	CString strPath = m_TreeFolder.GetItemText(hItem);
	HTREEITEM hParent = m_TreeFolder.GetParentItem(hItem);
	while (hParent)
	{
		strPath = m_TreeFolder.GetItemText(hParent) + "/" + strPath;
		hParent = m_TreeFolder.GetParentItem(hParent);
	}
	m_strCurrentFolder = strPath;
	RefreshList(strPath);
	*pResult = 0;
}

//-----------------------------------------------------------------------------
// List Logic
//-----------------------------------------------------------------------------
void CModelBrowser::RefreshList(const char *pszPath)
{
	m_ListModels.DeleteAllItems();
	
	CString strFilter;
	m_FilterEdit.GetWindowText(strFilter);
	strFilter.MakeLower();
	
	int nIndex = 0;

	// Prepare roots
	char szModDir[MAX_PATH], szGameDir[MAX_PATH];
	APP()->GetDirectory(DIR_MOD, szModDir);
	APP()->GetDirectory(DIR_GAME, szGameDir);

	CString roots[2];
	int nRoots = 0;
	if (szModDir[0]) roots[nRoots++] = szModDir;
	if (szGameDir[0]) roots[nRoots++] = szGameDir;

	for (int i = 0; i < nRoots; i++)
	{
		CString strSearch = roots[i] + pszPath + "\\*.mdl";
		strSearch.Replace('/', '\\'); // Safety format

		CFileFind finder;
		BOOL bWorking = finder.FindFile(strSearch);
		while (bWorking)
		{
			bWorking = finder.FindNextFile();
			if (finder.IsDots() || finder.IsDirectory()) continue;
			
			CString strFileName = finder.GetFileName();
			
			// Avoid duplicates if a mod overrides a base model
			LVFINDINFO info;
			info.flags = LVFI_STRING;
			info.psz = strFileName;
			if (m_ListModels.FindItem(&info) != -1) continue; 

			if (!strFilter.IsEmpty())
			{
				CString strTemp = strFileName;
				strTemp.MakeLower();
				if (strTemp.Find(strFilter) == -1) continue;
			}
			
			m_ListModels.InsertItem(nIndex++, strFileName);
		}
		finder.Close();
	}
}

void CModelBrowser::OnListSelChanged(NMHDR* pNMHDR, LRESULT* pResult)
{
	POSITION pos = m_ListModels.GetFirstSelectedItemPosition();
	if (pos)
	{
		int nIndex = m_ListModels.GetNextSelectedItem(pos);
		CString strFile = m_ListModels.GetItemText(nIndex, 0);
		m_strSelectedModel = m_strCurrentFolder + "/" + strFile;
		
		UpdatePreview();
	}
	*pResult = 0;
}

//-----------------------------------------------------------------------------
// Preview Logic
//-----------------------------------------------------------------------------
void CModelBrowser::UpdatePreview()
{
	// Cleanup old model
	if (m_pPreviewModel)
	{
		CStudioModelCache::Release((StudioModel*)m_pPreviewModel);
		m_pPreviewModel = NULL;
	}

	m_nSkin = 0; 
	m_nSkinCount = 0;
	m_strModelInfo = "";
	m_strSkinInfo = "";

	if (m_strSelectedModel.IsEmpty())
	{
		Invalidate(FALSE);
		return;
	}

	// Resolve Absolute Path
	// The loader expects a path it can fopen(). Since the CWD is /bin/, relative paths fail.
	// We must find where the file actually lives (Mod dir or Game dir).
	
	char szFullPath[MAX_PATH];
	szFullPath[0] = 0;
	bool bFound = false;

	// Check Mod Directory first (e.g. cstrike/models/...)
	char szGameDir[MAX_PATH];
	APP()->GetDirectory(DIR_MOD, szGameDir);
	
	// Remove trailing slash if present for cleaner concatenation
	size_t len = strlen(szGameDir);
	if (len > 0 && (szGameDir[len-1] == '\\' || szGameDir[len-1] == '/')) 
		szGameDir[len-1] = 0;

	sprintf(szFullPath, "%s\\%s", szGameDir, m_strSelectedModel.GetString());
	
	// Normalize slashes to backslashes
	for(int i=0; szFullPath[i]; i++) if(szFullPath[i] == '/') szFullPath[i] = '\\';

	if (_access(szFullPath, 0) != -1)
	{
		bFound = true;
	}
	else
	{
		// Check Base Game Directory (e.g. hl2/models/...)
		APP()->GetDirectory(DIR_GAME, szGameDir);
		len = strlen(szGameDir);
		if (len > 0 && (szGameDir[len-1] == '\\' || szGameDir[len-1] == '/')) 
			szGameDir[len-1] = 0;

		sprintf(szFullPath, "%s\\%s", szGameDir, m_strSelectedModel.GetString());
		for(int i=0; szFullPath[i]; i++) if(szFullPath[i] == '/') szFullPath[i] = '\\';

		if (_access(szFullPath, 0) != -1)
		{
			bFound = true;
		}
	}

	// Load Model using Absolute Path
	if (bFound)
	{
		m_pPreviewModel = (StudioModel*)CStudioModelCache::CreateModel(szFullPath);
	}
	else
	{
		// Try relative as last resort (system paths)
		m_pPreviewModel = (StudioModel*)CStudioModelCache::CreateModel(m_strSelectedModel);
	}

	// Setup Model
	if (m_pPreviewModel)
	{
		// Reset
		QAngle ang(0,0,0);
		m_pPreviewModel->SetAngles(ang); 
		m_pPreviewModel->SetOrigin(0,0,0);
		m_pPreviewModel->SetSequence(0);
		m_pPreviewModel->SetSkin(0);

		// Get info (Physics/Dynamic)
		DetectModelType(bFound ? szFullPath : m_strSelectedModel);
	}
	else
	{
		m_strModelInfo = "Error loading model";
	}

	Invalidate(FALSE); 
}

//-----------------------------------------------------------------------------
// Detect Model Compatibility
// Purpose: Checks for .phy file (Physics) and Sequences (Dynamic)
//-----------------------------------------------------------------------------
void CModelBrowser::DetectModelType(const char* fullPath)
{
	CString strInfo = "";
	bool bIsStatic = true;
	bool bIsPhysics = false;
	bool bIsDynamic = false;

	// Check Physics (.phy exists?)
	// We replace the extension in the absolute path to check for the companion file.
	CString strPhy = fullPath;
	strPhy.Replace(".mdl", ".phy");
	
	// _access returns 0 if file exists
	if (_access(strPhy, 0) != -1) 
	{
		bIsPhysics = true;
	}

	if (m_pPreviewModel)
	{
		// Check skin count using the accessor we added to StudioModel.h
		studiohdr_t *pHdr = m_pPreviewModel->GetStudioHeader();
		
		if (pHdr)
		{
			m_nSkinCount = pHdr->numskinfamilies;
		}
		else
		{
			m_nSkinCount = 0;
		}

		if (m_nSkinCount > 1) 
			m_strSkinInfo.Format("Skin: %d / %d (Right Click to Cycle)", m_nSkin + 1, m_nSkinCount);
		else
			m_strSkinInfo = "Skin: 1 / 1";

		// Check for animations
		if (m_pPreviewModel->GetSequenceCount() > 1) 
		{
			bIsDynamic = true;
		}
	}

	// Build the info string
	strInfo = "Static";
	if (bIsPhysics) strInfo += " | Physics";
	if (bIsDynamic) strInfo += " | Dynamic";

	m_strModelInfo = strInfo;
}

//-----------------------------------------------------------------------------
// Draw
//-----------------------------------------------------------------------------
void CModelBrowser::Draw3DPreview()
{
	if (!m_pRender) return;

	// Viewport Size
	CRect rect;
	m_PreviewBox.GetClientRect(&rect);
	
	// FIX: Move SetSize here to ensure FOV is correct every frame. 
	// This might technically cause a repaint cycle if Windows is weird, but without it
	// the camera shows the map. If it freezes, delete this one line.
	m_pRender->SetSize(rect.Width(), rect.Height());

	// Clear (Manual GDI)
	CDC *pDC = m_PreviewBox.GetDC();
	if (pDC)
	{
		pDC->FillSolidRect(&rect, RGB(64, 64, 64)); 
		m_PreviewBox.ReleaseDC(pDC);
	}

	// Calculate bounds and center
	Vector vecCenter = Vector(0,0,0);
	float flRadius = 64.0f;

	if (m_pPreviewModel)
	{
		QAngle ang(0,0,0);
		m_pPreviewModel->SetAngles(ang); 
		m_pPreviewModel->SetOrigin(0,0,0);
		m_pPreviewModel->SetSkin(m_nSkin);

		// Calc Bounds
		Vector mins, maxs;
		m_pPreviewModel->SetSequence(0); 
		m_pPreviewModel->ExtractBbox(mins, maxs);
		
		if (mins == maxs) { mins = Vector(-16,-16,-16); maxs = Vector(16,16,16); }
		vecCenter = (mins + maxs) * 0.5f;
		flRadius = (maxs - mins).Length() * 0.5f;
	}

	float dist = flRadius * 2.5f * m_fZoom; 
	if (dist < 32) dist = 32;

	CCamera cam;
	Vector vecView;
	QAngle angView(m_fPreviewPitch, m_fPreviewYaw, 0);
	Vector vecForward;
	AngleVectors(angView, &vecForward);
	
	vecView = vecCenter - (vecForward * dist);
	
	cam.SetViewPoint(vecView);
	cam.SetViewTarget(vecCenter); 
	cam.SetFrustum(90.0f, 0.0f, 1.0f, 10000.0f);

	m_pRender->SetCamera(&cam);
	m_pRender->SetProjectionMode(PROJECTION_PERSPECTIVE);
	m_pRender->SetDefaultRenderMode(RENDER_MODE_TEXTURED); 
	m_pRender->SetRenderMode(RENDER_MODE_TEXTURED);
	m_pRender->RenderEnable(RENDER_GRID, true);

	// ISOLATED DRAW (Pre/Post to hide map)
	m_pRender->PreRender();
	m_pRender->BeginRenderHitTarget(NULL);
		if (m_pPreviewModel) m_pPreviewModel->DrawModel(m_pRender);
		else m_pRender->RenderWireframeBox(Vector(-20,-20,-20), Vector(20,20,20), 255, 0, 0);
	m_pRender->EndRenderHitTarget();
	m_pRender->PostRender();

	// Overlay Text
	if (pDC = m_PreviewBox.GetDC())
	{
		pDC->SetTextColor(RGB(0, 255, 0)); 
		pDC->SetBkMode(TRANSPARENT);
		
		rect.top = rect.bottom - 36;
		pDC->DrawText(m_strModelInfo, &rect, DT_CENTER | DT_SINGLELINE);
		
		rect.top += 16;
		pDC->DrawText(m_strSkinInfo, &rect, DT_CENTER | DT_SINGLELINE);
		
		m_PreviewBox.ReleaseDC(pDC);
	}
}

//-----------------------------------------------------------------------------
// Inputs
//-----------------------------------------------------------------------------
void CModelBrowser::OnLButtonDown(UINT nFlags, CPoint point)
{
	CRect rect;
	m_PreviewBox.GetWindowRect(&rect);
	ScreenToClient(&rect);
	
	if (rect.PtInRect(point))
	{
		m_bDragging = true;
		m_ptLastMouse = point;
		SetCapture();
	}
	CDialog::OnLButtonDown(nFlags, point);
}

void CModelBrowser::OnMouseMove(UINT nFlags, CPoint point)
{
	if (m_bDragging)
	{
		float dx = (float)(point.x - m_ptLastMouse.x);
		float dy = (float)(point.y - m_ptLastMouse.y);
		m_fPreviewYaw -= dx;   
		m_fPreviewPitch += dy; 
		if (m_fPreviewPitch > 89) m_fPreviewPitch = 89;
		if (m_fPreviewPitch < -89) m_fPreviewPitch = -89;
		m_ptLastMouse = point;
		Draw3DPreview();
	}
	CDialog::OnMouseMove(nFlags, point);
}

void CModelBrowser::OnLButtonUp(UINT nFlags, CPoint point)
{
	if (m_bDragging) { m_bDragging = false; ReleaseCapture(); }
	CDialog::OnLButtonUp(nFlags, point);
}

BOOL CModelBrowser::OnMouseWheel(UINT nFlags, short zDelta, CPoint point)
{
	CPoint clientPt = point;
	ScreenToClient(&clientPt);
	CRect rect;
	m_PreviewBox.GetWindowRect(&rect);
	ScreenToClient(&rect);

	if (rect.PtInRect(clientPt))
	{
		m_fZoom -= (zDelta * 0.001f);
		if (m_fZoom < 0.1f) m_fZoom = 0.1f;
		Draw3DPreview();
		return TRUE;
	}
	return CDialog::OnMouseWheel(nFlags, zDelta, point);
}

void CModelBrowser::OnRButtonDown(UINT nFlags, CPoint point)
{
	CRect rect;
	m_PreviewBox.GetWindowRect(&rect);
	ScreenToClient(&rect);

	if (rect.PtInRect(point) && m_nSkinCount > 1)
	{
		m_nSkin++;
		if (m_nSkin >= m_nSkinCount) m_nSkin = 0;
		
		// Update Text
		m_strSkinInfo.Format("Skin: %d / %d (Right Click to Cycle)", m_nSkin + 1, m_nSkinCount);
		
		Draw3DPreview(); 
		
		// Force standard Invalidate just in case GDI needs a nudge
		CRect textRect = rect;
		textRect.top = rect.bottom - 40;
		InvalidateRect(&textRect, FALSE);
	}

	CDialog::OnRButtonDown(nFlags, point);
}

// Helpers
void CModelBrowser::OnPaint() { CPaintDC dc(this); Draw3DPreview(); }
void CModelBrowser::SetInitialModel(const char *pszModelName) { m_strSelectedModel = pszModelName; }

void CModelBrowser::GetSelectedModel(char *pszName, int nMaxLen)
{
	// strncpy does not guarantee null-termination. 
	// This prevents memory corruption if the model path is extremely long.
	strncpy(pszName, m_strSelectedModel, nMaxLen);
	pszName[nMaxLen - 1] = '\0';
}

void CModelBrowser::OnListDblClick(NMHDR* pNMHDR, LRESULT* pResult) { OnOK(); *pResult = 0; }
void CModelBrowser::OnFilterChange() { if (!m_strCurrentFolder.IsEmpty()) RefreshList(m_strCurrentFolder); }
void CModelBrowser::OnOK() { CDialog::OnOK(); }