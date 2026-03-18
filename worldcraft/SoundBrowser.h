#pragma once
#include "resource.h"
#include <afxtempl.h>

class CSoundBrowser : public CDialog
{
public:
	CSoundBrowser(CWnd* pParent = NULL);
	virtual ~CSoundBrowser();

	void SetInitialSound(const char *pszSoundName);
	void GetSelectedSound(char *pszName, int nMaxLen);

	enum { IDD = IDD_SOUND_BROWSER };

protected:
	virtual void DoDataExchange(CDataExchange* pDX);
	virtual BOOL OnInitDialog();
	virtual void OnOK();
	virtual void OnCancel();
	
	afx_msg void OnSize(UINT nType, int cx, int cy);
	afx_msg void OnFilterChange();
	afx_msg void OnListSelChanged(NMHDR* pNMHDR, LRESULT* pResult);
	afx_msg void OnListDblClick(NMHDR* pNMHDR, LRESULT* pResult);
	afx_msg void OnBtnPlay();
	afx_msg void OnBtnStop();

	DECLARE_MESSAGE_MAP()

private:
	void ScanAudioFiles(const char* pszRoot, const char* pszRelPath);
	void RefreshList();
	void StopAudio();
	void PlayAudio(const char* relPath);

	CListCtrl m_ListSounds;
	CEdit m_FilterEdit;
	
	CStringArray m_AllSounds; // Cache to make filtering lightning fast
	CString m_strSelectedSound;
};