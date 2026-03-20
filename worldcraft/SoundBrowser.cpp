#include "stdafx.h"
#include <io.h>
#include "Worldcraft.h"
#include "SoundBrowser.h"
#include <mmsystem.h>

BEGIN_MESSAGE_MAP(CSoundBrowser, CDialog)
	ON_WM_SIZE()
	ON_EN_CHANGE(IDC_SOUND_FILTER, OnFilterChange)
	ON_NOTIFY(LVN_ITEMCHANGED, IDC_SOUND_LIST, OnListSelChanged)
	ON_NOTIFY(NM_DBLCLK, IDC_SOUND_LIST, OnListDblClick)
	ON_BN_CLICKED(IDC_SOUND_PLAY, OnBtnPlay)
	ON_BN_CLICKED(IDC_SOUND_STOP, OnBtnStop)
END_MESSAGE_MAP()

CSoundBrowser::CSoundBrowser(CWnd* pParent) : CDialog(CSoundBrowser::IDD, pParent)
{
	m_strSelectedSound = "";
}

CSoundBrowser::~CSoundBrowser()
{
	StopAudio();
}

void CSoundBrowser::DoDataExchange(CDataExchange* pDX)
{
	CDialog::DoDataExchange(pDX);
	DDX_Control(pDX, IDC_SOUND_LIST, m_ListSounds);
	DDX_Control(pDX, IDC_SOUND_FILTER, m_FilterEdit);
}

BOOL CSoundBrowser::OnInitDialog()
{
	CDialog::OnInitDialog();

	m_ListSounds.InsertColumn(0, "Sound File", LVCFMT_LEFT, 280);
	m_ListSounds.SetExtendedStyle(LVS_EX_FULLROWSELECT | LVS_EX_GRIDLINES);

	// Find the sound directories (Mod first, then Base Game)
	char szModDir[MAX_PATH], szGameDir[MAX_PATH];
	APP()->GetDirectory(DIR_MOD, szModDir);
	APP()->GetDirectory(DIR_GAME, szGameDir);

	if (szModDir[0]) 
	{
		CString strStartPath = CString(szModDir) + "sound";
		ScanAudioFiles(strStartPath, "");
	}
	if (szGameDir[0]) 
	{
		CString strStartPath = CString(szGameDir) + "sound";
		ScanAudioFiles(strStartPath, "");
	}

	RefreshList();

	// Select initial
	if (!m_strSelectedSound.IsEmpty())
	{
		LVFINDINFO info;
		info.flags = LVFI_STRING;
		info.psz = m_strSelectedSound;
		int nIndex = m_ListSounds.FindItem(&info);
		if (nIndex != -1)
		{
			m_ListSounds.SetItemState(nIndex, LVIS_SELECTED | LVIS_FOCUSED, LVIS_SELECTED | LVIS_FOCUSED);
			m_ListSounds.EnsureVisible(nIndex, FALSE);
		}
	}

	return TRUE;
}

// Recursive scanner to build the master cache
void CSoundBrowser::ScanAudioFiles(const char* pszRoot, const char* pszRelPath)
{
	CFileFind finder;
	CString strSearch = CString(pszRoot) + "\\*.*";
	
	BOOL bWorking = finder.FindFile(strSearch);
	while (bWorking)
	{
		bWorking = finder.FindNextFile();
		if (finder.IsDots()) continue;

		if (finder.IsDirectory())
		{
			CString newRel = CString(pszRelPath) + finder.GetFileName() + "/";
			ScanAudioFiles(finder.GetFilePath(), newRel);
		}
		else
		{
			CString ext = finder.GetFileName().Right(4);
			ext.MakeLower();
			if (ext == ".wav" || ext == ".mp3")
			{
				CString relFile = CString(pszRelPath) + finder.GetFileName();
				
				// Prevent duplicates (Mod overrides Game)
				bool bExists = false;
				for (int i=0; i < m_AllSounds.GetSize(); i++) {
					if (!m_AllSounds[i].CompareNoCase(relFile)) { bExists = true; break; }
				}
				if (!bExists) m_AllSounds.Add(relFile);
			}
		}
	}
	finder.Close();
}

void CSoundBrowser::RefreshList()
{
	m_ListSounds.DeleteAllItems();
	m_ListSounds.SetRedraw(FALSE);

	CString strFilter;
	m_FilterEdit.GetWindowText(strFilter);
	strFilter.MakeLower();

	int nIndex = 0;
	for (int i = 0; i < m_AllSounds.GetSize(); i++)
	{
		if (!strFilter.IsEmpty())
		{
			CString strTemp = m_AllSounds[i];
			strTemp.MakeLower();
			if (strTemp.Find(strFilter) == -1) continue;
		}
		m_ListSounds.InsertItem(nIndex++, m_AllSounds[i]);
	}

	m_ListSounds.SetRedraw(TRUE);
}

void CSoundBrowser::OnFilterChange() { RefreshList(); }

void CSoundBrowser::OnListSelChanged(NMHDR* pNMHDR, LRESULT* pResult)
{
	POSITION pos = m_ListSounds.GetFirstSelectedItemPosition();
	if (pos)
	{
		int nIndex = m_ListSounds.GetNextSelectedItem(pos);
		m_strSelectedSound = m_ListSounds.GetItemText(nIndex, 0);
		PlayAudio(m_strSelectedSound);
	}
	*pResult = 0;
}

void CSoundBrowser::OnListDblClick(NMHDR* pNMHDR, LRESULT* pResult) { OnOK(); *pResult = 0; }

// --- AUDIO PLAYBACK ---
void CSoundBrowser::StopAudio()
{
	PlaySound(NULL, NULL, 0); // Stops WAV
	mciSendString("close myaudio", NULL, 0, NULL); // Stops MP3
}

void CSoundBrowser::PlayAudio(const char* relPath)
{
	StopAudio();

	// Resolve absolute path (Check mod first, then game)
	char szAbsPath[MAX_PATH];
	char szModDir[MAX_PATH];
	APP()->GetDirectory(DIR_MOD, szModDir);
	sprintf(szAbsPath, "%s\\sound\\%s", szModDir, relPath);
	for(int i=0; szAbsPath[i]; i++) if(szAbsPath[i] == '/') szAbsPath[i] = '\\';

	if (_access(szAbsPath, 0) == -1)
	{
		char szGameDir[MAX_PATH];
		APP()->GetDirectory(DIR_GAME, szGameDir);
		sprintf(szAbsPath, "%s\\sound\\%s", szGameDir, relPath);
		for(int i=0; szAbsPath[i]; i++) if(szAbsPath[i] == '/') szAbsPath[i] = '\\';
	}

	CString ext = CString(relPath).Right(4);
	ext.MakeLower();

	if (ext == ".wav")
	{
		PlaySound(szAbsPath, NULL, SND_FILENAME | SND_ASYNC | SND_NODEFAULT);
	}
	else if (ext == ".mp3")
	{
		CString cmd;
		cmd.Format("open \"%s\" type mpegvideo alias myaudio", szAbsPath);
		mciSendString(cmd, NULL, 0, NULL);
		mciSendString("play myaudio", NULL, 0, NULL);
	}
}

void CSoundBrowser::OnBtnPlay() { PlayAudio(m_strSelectedSound); }
void CSoundBrowser::OnBtnStop() { StopAudio(); }
void CSoundBrowser::OnOK() { StopAudio(); CDialog::OnOK(); }
void CSoundBrowser::OnCancel() { StopAudio(); CDialog::OnCancel(); }

void CSoundBrowser::SetInitialSound(const char *pszSoundName) { m_strSelectedSound = pszSoundName; }
void CSoundBrowser::GetSelectedSound(char *pszName, int nMaxLen)
{
	strncpy(pszName, m_strSelectedSound, nMaxLen);
	pszName[nMaxLen - 1] = '\0';
}

void CSoundBrowser::OnSize(UINT nType, int cx, int cy)
{
	CDialog::OnSize(nType, cx, cy);
	if (!m_ListSounds.GetSafeHwnd()) return;

	int margin = 8;
	int filterH = 20;
	int btnH = 24;
	int btnW = 75;

	m_FilterEdit.MoveWindow(margin + 20, margin, cx - margin*2 - 20, filterH);
	
	int listTop = margin + filterH + margin;
	int listBot = cy - margin - btnH - margin;
	m_ListSounds.MoveWindow(margin, listTop, cx - margin*2, listBot - listTop);

	// Set column width to stretch
	m_ListSounds.SetColumnWidth(0, cx - margin*2 - 20);

	GetDlgItem(IDC_SOUND_PLAY)->MoveWindow(margin, cy - margin - btnH, 50, btnH);
	GetDlgItem(IDC_SOUND_STOP)->MoveWindow(margin + 55, cy - margin - btnH, 50, btnH);

	GetDlgItem(IDCANCEL)->MoveWindow(cx - margin - btnW, cy - margin - btnH, btnW, btnH);
	GetDlgItem(IDOK)->MoveWindow(cx - margin*2 - btnW*2, cy - margin - btnH, btnW, btnH);
}