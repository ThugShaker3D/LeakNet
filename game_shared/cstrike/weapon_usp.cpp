//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: Fixed USP
//
//=============================================================================

#include "cbase.h"
#include "weapon_csbase.h"
#include "activitylist.h" // Required for ActivityList_IndexForName

#if defined( CLIENT_DLL )
#define CWeaponUSP C_WeaponUSP
#include "c_cs_player.h"
#else
#include "cs_player.h"
#endif

// Define integers to hold the registered activity IDs
static int iActDrawSilenced;
static int iActDetachSilencer;
static int iActAttachSilencer;
static int iActPrimaryAttackSilenced;
static int iActDryFireSilenced;
static int iActReloadSilenced;
static int iActIdleSilenced;


class CWeaponUSP : public CWeaponCSBase
{
public:
	DECLARE_CLASS(CWeaponUSP, CWeaponCSBase);
	DECLARE_NETWORKCLASS();
	DECLARE_PREDICTABLE();

	CWeaponUSP();

	virtual void Spawn();
	virtual void Precache();

	virtual void PrimaryAttack();
	virtual void SecondaryAttack();

	virtual bool Deploy();
	virtual bool Holster(CBaseCombatWeapon* pSwitchingTo = NULL);

	virtual bool Reload();
	virtual void WeaponIdle();

private:
	CWeaponUSP(const CWeaponUSP&);
	void USPFire(float flSpread, float flCycleTime, bool fUseSemi);

	// Helpers
	void UpdateSilencerBodygroup();
	bool SendWeaponAnimSequence(const char* szSeqName);

	CNetworkVar(bool, m_bSilencerOn);
	float m_flLastFire;
};

IMPLEMENT_NETWORKCLASS_ALIASED(WeaponUSP, DT_WeaponUSP)

BEGIN_NETWORK_TABLE(CWeaponUSP, DT_WeaponUSP)
#ifdef CLIENT_DLL
RecvPropInt(RECVINFO(m_bSilencerOn))
#else
SendPropInt(SENDINFO(m_bSilencerOn), 1, SPROP_UNSIGNED)
#endif
END_NETWORK_TABLE()

BEGIN_PREDICTION_DATA(CWeaponUSP)
END_PREDICTION_DATA()

LINK_ENTITY_TO_CLASS(weapon_usp, CWeaponUSP);
PRECACHE_WEAPON_REGISTER(weapon_usp);


CWeaponUSP::CWeaponUSP()
{
	m_flLastFire = 0;
	m_bSilencerOn = false;
}


void CWeaponUSP::Spawn()
{
	m_flAccuracy = 0.92;
	BaseClass::Spawn();
}


void CWeaponUSP::Precache()
{
	BaseClass::Precache();

	iActDrawSilenced = ActivityList_IndexForName("ACT_VM_DRAW_SILENCED");
	iActDetachSilencer = ActivityList_IndexForName("ACT_VM_DETACH_SILENCER");
	iActAttachSilencer = ActivityList_IndexForName("ACT_VM_ATTACH_SILENCER");
	iActPrimaryAttackSilenced = ActivityList_IndexForName("ACT_VM_PRIMARYATTACK_SILENCED");
	iActDryFireSilenced = ActivityList_IndexForName("ACT_VM_DRYFIRE_SILENCED");
	iActReloadSilenced = ActivityList_IndexForName("ACT_VM_RELOAD_SILENCED");
	iActIdleSilenced = ActivityList_IndexForName("ACT_VM_IDLE_SILENCED");
}

void CWeaponUSP::UpdateSilencerBodygroup()
{
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (!pPlayer) return;

	CBaseViewModel* vm = pPlayer->GetViewModel();
	if (vm)
	{
		// Set Bodygroup 1 to ON/OFF
		vm->SetBodygroup(1, m_bSilencerOn ? 1 : 0);
	}
}

// Helper: Safely find and play a sequence by string name
bool CWeaponUSP::SendWeaponAnimSequence(const char* szSeqName)
{
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (!pPlayer) return false;

	CBaseViewModel* vm = pPlayer->GetViewModel();
	if (!vm) return false;

	int iSeq = vm->LookupSequence(szSeqName);

	// If sequence is found, play it
	if (iSeq != -1)
	{
		vm->SendViewModelMatchingSequence(iSeq);
		return true;
	}

	return false;
}

bool CWeaponUSP::Deploy()
{
	m_flAccuracy = 0.92;

	// Call DefaultDeploy FIRST to load the model.
	bool bDeployed = DefaultDeploy((char*)GetViewModel(), (char*)GetWorldModel(), ACT_VM_DRAW, "weapon_usp");

	if (bDeployed)
	{
		// Model is now loaded, safe to update bodygroup
		UpdateSilencerBodygroup();

		// Override animation with the correct silenced/unsilenced draw sequence
		if (m_bSilencerOn)
			SendWeaponAnimSequence("draw");
		else
			SendWeaponAnimSequence("draw_unsil");
	}

	return bDeployed;
}

bool CWeaponUSP::Holster(CBaseCombatWeapon* pSwitchingTo)
{
	return BaseClass::Holster(pSwitchingTo);
}

void CWeaponUSP::SecondaryAttack()
{
	if (m_bSilencerOn)
	{
		// Attempt to play detach sequence
		if (!SendWeaponAnimSequence("detach_silencer"))
			SendWeaponAnim(ACT_VM_IDLE); // Fallback

		WeaponSound(SPECIAL2);
	}
	else
	{
		// Attempt to play attach sequence
		if (!SendWeaponAnimSequence("add_silencer"))
			SendWeaponAnim(ACT_VM_IDLE); // Fallback

		WeaponSound(SPECIAL3);
	}

	m_bSilencerOn = !m_bSilencerOn;

	// Update the bodygroup (visual mesh)
	UpdateSilencerBodygroup();

	m_flNextSecondaryAttack = gpGlobals->curtime + 3;
	m_flNextPrimaryAttack = gpGlobals->curtime + 3;
	m_flTimeWeaponIdle = gpGlobals->curtime + 3;
}


void CWeaponUSP::PrimaryAttack()
{
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (!pPlayer) return;

	UpdateSilencerBodygroup();

	if (m_bSilencerOn)
	{
		if (!FBitSet(pPlayer->GetFlags(), FL_ONGROUND))
			USPFire((1.3) * (1 - m_flAccuracy), 0.225, false);
		else if (pPlayer->GetAbsVelocity().Length2D() > 0)
			USPFire((0.25) * (1 - m_flAccuracy), 0.225, false);
		else if (FBitSet(pPlayer->GetFlags(), FL_DUCKING))
			USPFire((0.125) * (1 - m_flAccuracy), 0.225, false);
		else
			USPFire((0.15) * (1 - m_flAccuracy), 0.225, false);
	}
	else
	{
		if (!FBitSet(pPlayer->GetFlags(), FL_ONGROUND))
			USPFire((1.2) * (1 - m_flAccuracy), 0.225, false);
		else if (pPlayer->GetAbsVelocity().Length2D() > 0)
			USPFire((0.225) * (1 - m_flAccuracy), 0.225, false);
		else if (FBitSet(pPlayer->GetFlags(), FL_DUCKING))
			USPFire((0.08) * (1 - m_flAccuracy), 0.225, false);
		else
			USPFire((0.1) * (1 - m_flAccuracy), 0.225, false);
	}
}

void CWeaponUSP::USPFire(float flSpread, float flCycleTime, bool fUseSemi)
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	flCycleTime -= 0.075;
	m_iShotsFired++;

	if (m_iShotsFired > 1)
		return;

	if (m_flLastFire == 0)
		m_flLastFire = gpGlobals->curtime;
	else
	{
		m_flAccuracy -= (0.275) * (0.3 - (gpGlobals->curtime - m_flLastFire));

		if (m_flAccuracy > 0.92)
			m_flAccuracy = 0.92;
		else if (m_flAccuracy < 0.6)
			m_flAccuracy = 0.6;

		m_flLastFire = gpGlobals->curtime;
	}

	if (m_iClip1 <= 0)
	{
		if (m_bFireOnEmpty)
		{
			PlayEmptySound();
			m_flNextPrimaryAttack = gpGlobals->curtime + 0.2;
		}

		return;
	}

	m_flNextPrimaryAttack = m_flNextSecondaryAttack = gpGlobals->curtime + flCycleTime;
	m_iClip1--;

	// Use RandomInt to pick a shooting sequence (shoot1, shoot2, shoot3)
	char szAnim[32];
	int iRand = random->RandomInt(1, 3);

	if (m_bSilencerOn)
	{
		if (m_iClip1 > 0)
			Q_snprintf(szAnim, sizeof(szAnim), "shoot%d", iRand);
		else
			Q_snprintf(szAnim, sizeof(szAnim), "shootlast");
	}
	else
	{
		if (m_iClip1 > 0)
			Q_snprintf(szAnim, sizeof(szAnim), "shoot%d_unsil", iRand);
		else
			Q_snprintf(szAnim, sizeof(szAnim), "shootlast_unsil");
	}

	// Try custom sequence, fallback to standard ACT if something goes wrong
	if (!SendWeaponAnimSequence(szAnim))
	{
		SendWeaponAnim(ACT_VM_PRIMARYATTACK);
	}

	pPlayer->SetAnimation(PLAYER_ATTACK1);

	int damageAmt;
	if (m_bSilencerOn)
	{
		WeaponSound(SPECIAL1);
		damageAmt = 30;
	}
	else
	{
		WeaponSound(SINGLE);
		damageAmt = 34;
		pPlayer->m_fEffects |= EF_MUZZLEFLASH;
	}

	pPlayer->FireBullets3(
		pPlayer->Weapon_ShootPosition(),
		pPlayer->EyeAngles() + pPlayer->GetPunchAngle(),
		flSpread,
		4096,
		1,
		GetPrimaryAmmoType(),
		damageAmt,
		0.79,
		pPlayer);

	if (!m_iClip1 && pPlayer->GetAmmoCount(GetPrimaryAmmoType()) <= 0)
	{
		pPlayer->SetSuitUpdate("!HEV_AMO0", false, 0);
	}

	m_flTimeWeaponIdle = gpGlobals->curtime + 2;

	QAngle angle = pPlayer->GetPunchAngle();
	angle.x -= 2;
	pPlayer->SetPunchAngle(angle);
}


bool CWeaponUSP::Reload()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	if (pPlayer->GetAmmoCount(GetPrimaryAmmoType()) <= 0)
		return true;

	const char* szAnim = m_bSilencerOn ? "reload" : "reload_unsil";

	// Use standard Reload to calculate reload timer based on ACT_VM_RELOAD
	int iResult = DefaultReload(12, 0, ACT_VM_RELOAD);

	if (!iResult)
		return true;

	// Force the viewmodel to play the correct silenced/unsilenced sequence
	SendWeaponAnimSequence(szAnim);

	pPlayer->SetAnimation(PLAYER_RELOAD);
	m_flAccuracy = 0.92;
	return true;
}

void CWeaponUSP::WeaponIdle()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	pPlayer->GetAutoaimVector(AUTOAIM_10DEGREES);

	if (m_flTimeWeaponIdle > gpGlobals->curtime)
		return;

	if (m_iClip1 != 0)
	{
		m_flTimeWeaponIdle = gpGlobals->curtime + 60.0;

		const char* szAnim = m_bSilencerOn ? "idle" : "idle_unsil";
		if (!SendWeaponAnimSequence(szAnim))
			SendWeaponAnim(ACT_VM_IDLE);
	}
}