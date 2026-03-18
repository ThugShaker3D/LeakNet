//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: C4 Logic
//
//=============================================================================

#include "cbase.h"
#include "weapon_c4.h"
#include "in_buttons.h" 
#include "engine/IEngineSound.h"

#if defined( CLIENT_DLL )
#include "c_cs_player.h"
#else
#include "cs_player.h"
#include "cs_gamerules.h"
#include "items.h"
#include "explode.h" 
#endif

// -----------------------------------------------------------------------------
// Global List of Planted Bombs
// -----------------------------------------------------------------------------
CUtlVector<CPlantedC4*> g_PlantedC4s;

// -----------------------------------------------------------------------------
// Helper: Send BarTime Message
// -----------------------------------------------------------------------------
void SendBarTime(CBasePlayer* pPlayer, int duration)
{
#ifndef CLIENT_DLL
	if (!pPlayer) return;
	CSingleUserRecipientFilter user(pPlayer);
	user.MakeReliable();
	UserMessageBegin(user, "BarTime");
	WRITE_SHORT(duration);
	MessageEnd();
#endif
}

// -----------------------------------------------------------------------------
// CWeaponC4 Tables
// -----------------------------------------------------------------------------
IMPLEMENT_NETWORKCLASS_ALIASED(WeaponC4, DT_WeaponC4)

BEGIN_NETWORK_TABLE(CWeaponC4, DT_WeaponC4)
#ifdef CLIENT_DLL
RecvPropBool(RECVINFO(m_bStartedArming)),
RecvPropFloat(RECVINFO(m_fArmedTime))
#else
SendPropBool(SENDINFO(m_bStartedArming)),
SendPropFloat(SENDINFO(m_fArmedTime))
#endif
END_NETWORK_TABLE()

BEGIN_PREDICTION_DATA(CWeaponC4)
END_PREDICTION_DATA()

LINK_ENTITY_TO_CLASS(weapon_c4, CWeaponC4);
PRECACHE_WEAPON_REGISTER(weapon_c4);


CWeaponC4::CWeaponC4()
{
	m_bStartedArming = false;
	m_fArmedTime = 0;
}

void CWeaponC4::Precache()
{
	PrecacheModel("models/v_c4.mdl");
	PrecacheModel("models/w_c4.mdl"); // The carried world model

	// Precache the planted version
	PrecacheModel("models/weapons/w_c4_planted.mdl");

	PrecacheScriptSound("C4.PlantSound");

	BaseClass::Precache();
}

void CWeaponC4::Spawn()
{
	Precache();
	BaseClass::Spawn();
	SetModel("models/w_c4.mdl"); // Model on the player's back/floor

#ifndef CLIENT_DLL
	FallInit();
#endif
}


bool CWeaponC4::Deploy()
{
	m_bStartedArming = false;
	m_fArmedTime = 0;
	// Use ACT_VM_DRAW
	return DefaultDeploy((char*)GetViewModel(), (char*)GetWorldModel(), ACT_VM_DRAW, "weapon_c4");
}

bool CWeaponC4::Holster(CBaseCombatWeapon* pSwitchingTo)
{
	if (m_bStartedArming)
	{
		SendBarTime(GetPlayerOwner(), 0);
	}
	m_bStartedArming = false;
	m_fArmedTime = 0;
	return BaseClass::Holster(pSwitchingTo);
}

bool CWeaponC4::CanDrop()
{
	return false;
}


void CWeaponC4::PrimaryAttack()
{
	// Planting is handled in ItemPostFrame
}

// -----------------------------------------------------------------------------
// Purpose: Prevent CTs from picking up the C4 via 'give' or finding it on ground
// -----------------------------------------------------------------------------
void CWeaponC4::DefaultTouch(CBaseEntity* pOther)
{
	// Is it a player?
	if (pOther->IsPlayer())
	{
		CCSPlayer* pPlayer = (CCSPlayer*)pOther;

		// Is it a Counter-Terrorist?
		if (pPlayer->GetTeamNumber() == TEAM_CT)
		{
			// DENIED. Do not run the base touch (which picks it up).
			return;
		}
	}

	// Allow normal logic (Terrorists picking it up)
	BaseClass::DefaultTouch(pOther);
}

void CWeaponC4::SecondaryAttack()
{
#ifndef CLIENT_DLL
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (pPlayer)
		pPlayer->DropC4();
#endif
}


void CWeaponC4::ItemPostFrame()
{
	CCSPlayer* pPlayer = GetPlayerOwner();
	if (!pPlayer) return;

	if ((pPlayer->m_nButtons & IN_ATTACK) && (pPlayer->m_bInBombZone))
	{
		if (!m_bStartedArming)
		{
			// START ARMING
			m_bStartedArming = true;
			m_fArmedTime = gpGlobals->curtime + 3.0f; // 3 Seconds to plant

			// According to your screenshot, 'pressbutton' is ACT_VM_PRIMARYATTACK
			SendWeaponAnim(ACT_VM_PRIMARYATTACK);

			m_flTimeWeaponIdle = gpGlobals->curtime + 3.0f;

			SendBarTime(pPlayer, 3);
		}
		else
		{
			// CHECK TIMER
			if (gpGlobals->curtime >= m_fArmedTime)
			{
				m_bStartedArming = false;
				SendBarTime(pPlayer, 0);

#ifndef CLIENT_DLL
				// PLANT BOMB
				Vector vecOrigin = pPlayer->GetAbsOrigin();

				CPlantedC4* pBomb = (CPlantedC4*)CreateEntityByName("planted_c4");
				if (pBomb)
				{
					// Use 'planted_c4' spawn logic (uses the new model path)
					pBomb->SetAbsOrigin(vecOrigin);
					pBomb->SetOwnerEntity(pPlayer);
					pBomb->Spawn();

					CSGameRules()->GiveC4(true);

					pPlayer->Weapon_Drop(this, NULL, NULL);
					UTIL_Remove(this);
				}
#endif
				return;
			}
		}
	}
	else
	{
		// BUTTON RELEASED
		if (m_bStartedArming)
		{
			m_bStartedArming = false;
			m_fArmedTime = 0;

			SendWeaponAnim(ACT_VM_IDLE);
			m_flTimeWeaponIdle = gpGlobals->curtime + 0.1f;

			SendBarTime(pPlayer, 0);
		}
	}

	BaseClass::ItemPostFrame();
}


// =============================================================================
// PLANTED C4 IMPLEMENTATION
// =============================================================================

IMPLEMENT_NETWORKCLASS_ALIASED(PlantedC4, DT_PlantedC4)

BEGIN_NETWORK_TABLE(CPlantedC4, DT_PlantedC4)
#ifdef CLIENT_DLL
RecvPropFloat(RECVINFO(m_flC4Blow)),
#else
SendPropFloat(SENDINFO(m_flC4Blow)),
#endif
END_NETWORK_TABLE()

LINK_ENTITY_TO_CLASS(planted_c4, CPlantedC4);

void CPlantedC4::Spawn(void)
{
	Precache();
	// Using the correct planted model path provided by user
	SetModel("models/weapons/w_c4_planted.mdl");

	m_takedamage = DAMAGE_NO;
	SetSolid(SOLID_BBOX);
	SetMoveType(MOVETYPE_NONE);
	SetCollisionGroup(COLLISION_GROUP_NONE);

	g_PlantedC4s.AddToTail(this);

	// Blow up in 45 seconds
	m_flC4Blow = gpGlobals->curtime + 45.0f;

	m_bJustBlew = false;

	SetThink(&CPlantedC4::C4Think);
	SetNextThink(gpGlobals->curtime + 0.1f);
}

void CPlantedC4::Precache(void)
{
	PrecacheModel("models/weapons/w_c4_planted.mdl");
	PrecacheScriptSound("C4.PlantSound");
}

void CPlantedC4::C4Think(void)
{
	float flTimeRemaining = m_flC4Blow - gpGlobals->curtime;

	if (flTimeRemaining <= 0)
	{
		Explode();
		return;
	}

	// Beep Frequency
	float flNextBeepInterval = 1.0f;

	if (flTimeRemaining < 2.0f)		flNextBeepInterval = 0.1f;
	else if (flTimeRemaining < 5.0f)	flNextBeepInterval = 0.2f;
	else if (flTimeRemaining < 10.0f) flNextBeepInterval = 0.5f;
	else if (flTimeRemaining < 20.0f) flNextBeepInterval = 1.0f;

	EmitSound("C4.PlantSound");

	SetNextThink(gpGlobals->curtime + flNextBeepInterval);
}

void CPlantedC4::Explode(void)
{
	m_bJustBlew = true;

#ifndef CLIENT_DLL
	// Visuals
	ExplosionCreate(GetAbsOrigin(), GetAbsAngles(), this, 500, 500,
		SF_ENVEXPLOSION_NODAMAGE | SF_ENVEXPLOSION_NOSPARKS | SF_ENVEXPLOSION_NODLIGHTS);

	// Damage
	CTakeDamageInfo info(this, GetOwnerEntity(), 500, DMG_BLAST);
	RadiusDamage(info, GetAbsOrigin(), 500, CLASS_NONE);

	// Trigger Win
	CCSGameRules* pRules = CSGameRules();
	if (pRules)
	{
		pRules->m_bTargetBombed = true;
		pRules->CheckWinConditions();
	}

	// Cleanup
	SetThink(&CBaseEntity::SUB_Remove);
	SetNextThink(gpGlobals->curtime + 3.0f);
#endif
}