//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: Fixed C4 Header
//
//=============================================================================

#ifndef WEAPON_C4_H
#define WEAPON_C4_H
#ifdef _WIN32
#pragma once
#endif

#include "weapon_csbase.h"
#include "utlvector.h"

#ifdef CLIENT_DLL
#define CWeaponC4 C_WeaponC4
#define CPlantedC4 C_PlantedC4
#endif

#define WEAPON_C4_CLASSNAME "weapon_c4"

// Legacy compatibility
class CWeaponC4;
typedef CWeaponC4 CC4;

// -----------------------------------------------------------------------------
// The C4 Weapon Class
// -----------------------------------------------------------------------------
class CWeaponC4 : public CWeaponCSBase
{
public:
	DECLARE_CLASS(CWeaponC4, CWeaponCSBase);
	DECLARE_NETWORKCLASS();
	DECLARE_PREDICTABLE();

	CWeaponC4();

	virtual void Spawn();
	virtual void Precache();
	virtual bool Deploy();
	virtual bool Holster(CBaseCombatWeapon* pSwitchingTo = NULL);

	virtual void PrimaryAttack();
	virtual void SecondaryAttack();

	virtual void ItemPostFrame();

	// Added logic to deny CT pickup
	virtual void DefaultTouch(CBaseEntity* pOther);

	virtual bool CanDrop();
	virtual bool CanBeSelected() { return true; }

	CNetworkVar(bool, m_bStartedArming);
	CNetworkVar(float, m_fArmedTime);

private:
	CWeaponC4(const CWeaponC4&);
};

// -----------------------------------------------------------------------------
// The Planted Bomb Class
// -----------------------------------------------------------------------------
class CPlantedC4 : public CBaseAnimating
{
public:
	DECLARE_CLASS(CPlantedC4, CBaseAnimating);
	DECLARE_NETWORKCLASS();

	void Spawn(void);
	void Precache(void);
	void C4Think(void);
	void Explode(void);

	CNetworkVar(float, m_flC4Blow);
	bool m_bJustBlew;
};

// Global list of planted bombs
extern CUtlVector<CPlantedC4*> g_PlantedC4s;

#endif // WEAPON_C4_H