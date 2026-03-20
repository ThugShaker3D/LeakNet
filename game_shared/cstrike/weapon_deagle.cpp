//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: Desert Eagle
//
//=============================================================================

#include "cbase.h" 
#include "decals.h" 
#include "cbase.h" 
#include "shake.h" 
#include "weapon_csbase.h"


#if defined( CLIENT_DLL )

#define CDEagle C_DEagle
#include "c_cs_player.h"

#else

#include "cs_player.h"

#endif


class CDEagle : public CWeaponCSBase
{
public:
	DECLARE_CLASS(CDEagle, CWeaponCSBase);
	DECLARE_NETWORKCLASS();
	DECLARE_PREDICTABLE();

	CDEagle();

	virtual void Spawn();
	virtual void Precache(); // Added for stability

	virtual void PrimaryAttack();

	// Refactored to match other fixed weapons
	void DEAGLEFire(float flSpread, float flCycleTime, bool fUseAutoAim);

	virtual bool Deploy();
	virtual bool Reload();
	virtual void WeaponIdle();

	// Note: Beam functions removed as they appear unused/broken in this codebase

	virtual bool UseDecrement() { return true; };

public:
	float m_flAccuracy;
	float m_flLastFire;

private:
	CDEagle(const CDEagle&);
};


IMPLEMENT_NETWORKCLASS_ALIASED(DEagle, DT_WeaponDEagle)

BEGIN_NETWORK_TABLE(CDEagle, DT_WeaponDEagle)
END_NETWORK_TABLE()

BEGIN_PREDICTION_DATA(CDEagle)
END_PREDICTION_DATA()

LINK_ENTITY_TO_CLASS(weapon_deagle, CDEagle);
PRECACHE_WEAPON_REGISTER(weapon_deagle);


CDEagle::CDEagle()
{
	m_flLastFire = 0;
}

void CDEagle::Precache()
{
	// FILipKOS: Precache to prevent spawn crashes
	PrecacheModel("models/v_pist_deagle.mdl");
	PrecacheModel("models/w_pist_deagle.mdl");

	BaseClass::Precache();
}

void CDEagle::Spawn()
{
	Precache(); // Ensure models are loaded

	BaseClass::Spawn();
	m_flAccuracy = 0.9;
}


bool CDEagle::Deploy()
{
	m_flAccuracy = 0.9;

	// FILipKOS: Force the Draw animation (deagle_draw)
	return DefaultDeploy((char*)GetViewModel(), (char*)GetWorldModel(), ACT_VM_DRAW, "weapon_deagle");
}


void CDEagle::PrimaryAttack()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	// Standard Deagle Accuracy/Spread Logic
	if (!FBitSet(pPlayer->GetFlags(), FL_ONGROUND))
		DEAGLEFire((1.5) * (1 - m_flAccuracy), 0.3, false);

	else if (pPlayer->GetAbsVelocity().Length2D() > 0)
		DEAGLEFire((0.25) * (1 - m_flAccuracy), 0.3, false);

	else if (FBitSet(pPlayer->GetFlags(), FL_DUCKING))
		DEAGLEFire((0.115) * (1 - m_flAccuracy), 0.3, false);

	else
		DEAGLEFire((0.13) * (1 - m_flAccuracy), 0.3, false);
}


void CDEagle::DEAGLEFire(float flSpread, float flCycleTime, bool fUseSemi)
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	flCycleTime -= 0.075;
	m_iShotsFired++;

	if (m_iShotsFired > 1)
		return;

	// Accuracy Modifier
	if (m_flLastFire == 0)
	{
		m_flLastFire = gpGlobals->curtime;
	}
	else
	{
		m_flAccuracy -= (0.35) * (0.4 - (gpGlobals->curtime - m_flLastFire));

		if (m_flAccuracy > 0.9)
			m_flAccuracy = 0.9;
		else if (m_flAccuracy < 0.55)
			m_flAccuracy = 0.55;

		m_flLastFire = gpGlobals->curtime;
	}

	// Empty Click
	if (m_iClip1 <= 0)
	{
		if (m_bFireOnEmpty)
		{
			PlayEmptySound();
			m_flNextPrimaryAttack = gpGlobals->curtime + 0.2;
		}
		return;
	}

	m_iClip1--;

	// FILipKOS: logic for animations
	if (m_iClip1 == 0)
	{
		// Last bullet fired! 
		// Use ACT_VM_DRYFIRE which maps to 'shoot_empty'
		SendWeaponAnim(ACT_VM_DRYFIRE);
	}
	else
	{
		// Normal shot
		// Maps to shoot1 or shoot2 randomly
		SendWeaponAnim(ACT_VM_PRIMARYATTACK);
	}

	pPlayer->m_fEffects |= EF_MUZZLEFLASH;
	pPlayer->SetAnimation(PLAYER_ATTACK1);

	Vector vecSrc = pPlayer->Weapon_ShootPosition();
	Vector vecDir = pPlayer->FireBullets3(
		vecSrc,
		pPlayer->EyeAngles() + pPlayer->GetPunchAngle(),
		flSpread,
		4096,
		2,
		GetPrimaryAmmoType(),
		54,
		0.81,
		pPlayer);

	WeaponSound(SINGLE);

	m_flNextPrimaryAttack = gpGlobals->curtime + flCycleTime;

	if (!m_iClip1 && pPlayer->GetAmmoCount(GetPrimaryAmmoType()) <= 0)
	{
		pPlayer->SetSuitUpdate("!HEV_AMO0", false, 0);
	}

	// FILipKOS: Set idle timer far enough so the gunshot anim finishes
	m_flTimeWeaponIdle = gpGlobals->curtime + 1.8;

	// Recoil
	QAngle punchAngle = pPlayer->GetPunchAngle();
	punchAngle.x -= 2;
	pPlayer->SetPunchAngle(punchAngle);
}


bool CDEagle::Reload()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	if (pPlayer->GetAmmoCount(GetPrimaryAmmoType()) <= 0)
		return false;

	float flReloadTime = 2.6f;

	// Call logic
	bool bReloaded = DefaultReload(7, ACT_VM_RELOAD, flReloadTime);

	if (bReloaded)
	{
		// Force Animation
		SendWeaponAnim(ACT_VM_RELOAD);

		// Lock Idle
		m_flTimeWeaponIdle = gpGlobals->curtime + flReloadTime;

		// Lock Firing (Prevents shooting mid-reload)
		m_flNextPrimaryAttack = gpGlobals->curtime + flReloadTime;
		m_flNextSecondaryAttack = gpGlobals->curtime + flReloadTime;
		pPlayer->m_flNextAttack = gpGlobals->curtime + flReloadTime;

		// Reset Accuracy
		m_flAccuracy = 0.9;
	}

	return bReloaded;
}

void CDEagle::WeaponIdle()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	pPlayer->GetAutoaimVector(AUTOAIM_10DEGREES);

	if (m_flTimeWeaponIdle > gpGlobals->curtime)
		return;

	// Play the actual Idle animation (idle1)
	SendWeaponAnim(ACT_VM_IDLE);

	m_flTimeWeaponIdle = gpGlobals->curtime + 20;
}