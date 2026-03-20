//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: The Big Green Gun
//
//=============================================================================

#include "cbase.h"
#include "weapon_csbasegun.h"


#if defined( CLIENT_DLL )
#define CWeaponAWP C_WeaponAWP
#include "c_cs_player.h"
#else
#include "cs_player.h"
#endif


class CWeaponAWP : public CWeaponCSBaseGun
{
public:
	DECLARE_CLASS(CWeaponAWP, CWeaponCSBaseGun);
	DECLARE_NETWORKCLASS();
	DECLARE_PREDICTABLE();

	CWeaponAWP();

	virtual void Spawn();
	virtual void Precache();

	virtual bool Deploy();
	virtual bool Reload();

	virtual void PrimaryAttack();
	virtual void SecondaryAttack();

	virtual void AWPFire(float flSpread, float flCycleTime);

	virtual float GetMaxSpeed() const;

private:
	CWeaponAWP(const CWeaponAWP&);
};

IMPLEMENT_NETWORKCLASS_ALIASED(WeaponAWP, DT_WeaponAWP)

BEGIN_NETWORK_TABLE(CWeaponAWP, DT_WeaponAWP)
END_NETWORK_TABLE()

BEGIN_PREDICTION_DATA(CWeaponAWP)
END_PREDICTION_DATA()

LINK_ENTITY_TO_CLASS(weapon_awp, CWeaponAWP);
PRECACHE_WEAPON_REGISTER(weapon_awp);


CWeaponAWP::CWeaponAWP()
{
}

void CWeaponAWP::Precache()
{
	PrecacheModel("models/v_snip_awp.mdl");
	PrecacheModel("models/w_snip_awp.mdl");

	BaseClass::Precache();
}

void CWeaponAWP::Spawn()
{
	Precache();

	CCSBaseGunInfo info;

	info.m_flAccuracyDivisor = -1;
	info.m_flAccuracyOffset = 0;
	info.m_flMaxInaccuracy = 0;

	info.m_iPenetration = 3;
	info.m_iDamage = 115;
	info.m_flRangeModifier = 0.99;

	info.m_flTimeToIdleAfterFire = 2;
	info.m_flIdleInterval = 60;

	CSBaseGunSpawn(&info);
}

bool CWeaponAWP::Deploy()
{
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (pPlayer)
	{
#ifndef CLIENT_DLL
		pPlayer->SetFOV(90);

		// Fix the inverted gun glitch
		CBaseViewModel* pViewModel = pPlayer->GetViewModel();
		if (pViewModel)
			pViewModel->m_fEffects &= ~EF_NODRAW;
#endif
	}

	return DefaultDeploy((char*)GetViewModel(), (char*)GetWorldModel(), ACT_VM_DRAW, "weapon_awp");
}

bool CWeaponAWP::Reload()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	// Unzoom if needed
	if (pPlayer->GetFOV() != 90)
	{
#ifndef CLIENT_DLL
		pPlayer->SetFOV(90);

		CBaseViewModel* pViewModel = pPlayer->GetViewModel();
		if (pViewModel)
			pViewModel->m_fEffects &= ~EF_NODRAW;
#endif
	}

	bool bReloaded = DefaultReload(10, ACT_VM_RELOAD, 2.9);

	if (bReloaded)
	{
		// Force the game to wait 2.9 seconds (plus a tiny buffer) before Idling again
		m_flTimeWeaponIdle = gpGlobals->curtime + 2.9f;

		// Ensure we can't shoot or switch instantly
		pPlayer->m_flNextAttack = gpGlobals->curtime + 2.9f;
	}

	return bReloaded;
}

void CWeaponAWP::SecondaryAttack()
{
#ifndef CLIENT_DLL
	CCSPlayer* pPlayer = GetPlayerOwner();
	CBaseViewModel* pViewModel = pPlayer->GetViewModel();

	if (pPlayer->GetFOV() == 90)
	{
		pPlayer->SetFOV(40); // Zoom 1
		if (pViewModel) pViewModel->m_fEffects |= EF_NODRAW;
	}
	else if (pPlayer->GetFOV() == 40)
	{
		pPlayer->SetFOV(10); // Zoom 2
		if (pViewModel) pViewModel->m_fEffects |= EF_NODRAW;
	}
	else
	{
		pPlayer->SetFOV(90); // Unzoom
		if (pViewModel) pViewModel->m_fEffects &= ~EF_NODRAW;
	}

	pPlayer->ResetMaxSpeed();

	WeaponSound(SPECIAL3);
#endif

	m_flNextSecondaryAttack = gpGlobals->curtime + 0.3;
}


void CWeaponAWP::PrimaryAttack()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	if (!FBitSet(pPlayer->GetFlags(), FL_ONGROUND))
		AWPFire(0.85, 1.45);

	else if (pPlayer->GetAbsVelocity().Length2D() > 140)
		AWPFire(0.25, 1.45);

	else if (pPlayer->GetAbsVelocity().Length2D() > 10)
		AWPFire(0.10, 1.45);

	else if (FBitSet(pPlayer->GetFlags(), FL_DUCKING))
		AWPFire(0.0, 1.45);

	else
		AWPFire(0.001, 1.45);
}


void CWeaponAWP::AWPFire(float flSpread, float flCycleTime)
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	if (pPlayer->GetFOV() != 90)
	{
		pPlayer->m_bResumeZoom = true;
		pPlayer->m_iLastZoom = pPlayer->GetFOV();

#ifndef CLIENT_DLL
		pPlayer->SetFOV(90);

		// Show the gun animation (bolt action)
		CBaseViewModel* pViewModel = pPlayer->GetViewModel();
		if (pViewModel)
			pViewModel->m_fEffects &= ~EF_NODRAW;
#endif
	}
	else
	{
		flSpread += 0.08;
	}

	if (!CSBaseGunFire(flSpread, flCycleTime))
		return;

	SendWeaponAnim(ACT_VM_PRIMARYATTACK);

	pPlayer->m_flEjectBrass = gpGlobals->curtime + 0.55;

	QAngle angle = pPlayer->GetPunchAngle();
	angle.x -= 2;
	pPlayer->SetPunchAngle(angle);
}


float CWeaponAWP::GetMaxSpeed() const
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	if (pPlayer->GetFOV() == 90)
	{
		return BaseClass::GetMaxSpeed();
	}
	else
	{
		return 150;
	}
}