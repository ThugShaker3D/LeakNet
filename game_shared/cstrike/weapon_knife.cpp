//====== Copyright © 1996-2003, Valve Corporation, All rights reserved. =======
//
// Purpose: Fixed Knife
//
//=============================================================================

#include "cbase.h"
#include "weapon_knife.h"

#if defined( CLIENT_DLL )
#include "c_cs_player.h"
#else
#include "cs_player.h"
#endif


#define	KNIFE_BODYHIT_VOLUME 128
#define	KNIFE_WALLHIT_VOLUME 512


Vector head_hull_mins(-16, -16, -18);
Vector head_hull_maxs(16, 16, 18);


// ----------------------------------------------------------------------------- //
// CKnife tables.
// ----------------------------------------------------------------------------- //

IMPLEMENT_NETWORKCLASS_ALIASED(Knife, DT_WeaponKnife)

BEGIN_NETWORK_TABLE(CKnife, DT_WeaponKnife)
#ifdef CLIENT_DLL
RecvPropInt(RECVINFO(m_iSwing))
#else
SendPropInt(SENDINFO(m_iSwing), 1, SPROP_UNSIGNED)
#endif
END_NETWORK_TABLE()

BEGIN_PREDICTION_DATA(CKnife)
END_PREDICTION_DATA()

LINK_ENTITY_TO_CLASS(weapon_knife, CKnife);
PRECACHE_WEAPON_REGISTER(weapon_knife);

#ifndef CLIENT_DLL

BEGIN_DATADESC(CKnife)
DEFINE_FUNCTION(CKnife, Smack)
END_DATADESC()

#endif

// ----------------------------------------------------------------------------- //
// CKnife implementation.
// ----------------------------------------------------------------------------- //

CKnife::CKnife()
{
	m_iSwing = 0;
}


bool CKnife::HasPrimaryAmmo()
{
	return true;
}


bool CKnife::CanBeSelected()
{
	return true;
}


void CKnife::Spawn()
{
	m_iClip1 = -1;
	BaseClass::Spawn();
}


bool CKnife::Deploy()
{
	CPASAttenuationFilter filter(this);
	filter.UsePredictionRules();
	EmitSound(filter, entindex(), "Weapon_Knife.Deploy");

	m_iSwing = 0;

	// Use standard Draw activity
	return DefaultDeploy((char*)GetViewModel(), (char*)GetWorldModel(), ACT_VM_DRAW, "weapon_knife");
}

bool CKnife::Holster(CBaseCombatWeapon* pSwitchingTo)
{
	if (GetPlayerOwner())
		GetPlayerOwner()->m_flNextAttack = gpGlobals->curtime + 0.5;

	return BaseClass::Holster(pSwitchingTo);
}

void CKnife::WeaponAnimation(int iAnimation)
{
}

void FindHullIntersection(const Vector& vecSrc, trace_t& tr, const Vector& mins, const Vector& maxs, CBaseEntity* pEntity)
{
	int			i, j, k;
	float		distance;
	Vector minmaxs[2] = { mins, maxs };
	trace_t tmpTrace;
	Vector		vecHullEnd = tr.endpos;
	Vector		vecEnd;

	distance = 1e6f;

	vecHullEnd = vecSrc + ((vecHullEnd - vecSrc) * 2);
	UTIL_TraceLine(vecSrc, vecHullEnd, MASK_SOLID, pEntity, COLLISION_GROUP_NONE, &tmpTrace);
	if (tmpTrace.fraction < 1.0)
	{
		tr = tmpTrace;
		return;
	}

	for (i = 0; i < 2; i++)
	{
		for (j = 0; j < 2; j++)
		{
			for (k = 0; k < 2; k++)
			{
				vecEnd.x = vecHullEnd.x + minmaxs[i][0];
				vecEnd.y = vecHullEnd.y + minmaxs[j][1];
				vecEnd.z = vecHullEnd.z + minmaxs[k][2];

				UTIL_TraceLine(vecSrc, vecEnd, MASK_SOLID, pEntity, COLLISION_GROUP_NONE, &tmpTrace);
				if (tmpTrace.fraction < 1.0)
				{
					float thisDistance = (tmpTrace.endpos - vecSrc).Length();
					if (thisDistance < distance)
					{
						tr = tmpTrace;
						distance = thisDistance;
					}
				}
			}
		}
	}
}


void CKnife::PrimaryAttack()
{
	Swing(1);
}

void CKnife::SecondaryAttack()
{
	Stab(1);
	SetNextThink(gpGlobals->curtime + 0.35);
}


void CKnife::Smack()
{
	if (!GetPlayerOwner())
		return;

	m_trHit.m_pEnt = m_pTraceHitEnt;
	CBaseEntity* pEntity = m_trHit.m_pEnt;

	if (!pEntity || (m_trHit.surface.flags & SURF_SKY))
		return;

	if (m_trHit.fraction == 1.0)
		return;

	pEntity->ImpactTrace(&m_trHit, DMG_BULLET, NULL);
}


void CKnife::SwingAgain()
{
	Swing(0);
}


void CKnife::WeaponIdle()
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	pPlayer->GetAutoaimVector(AUTOAIM_10DEGREES);

	if (m_flTimeWeaponIdle > gpGlobals->curtime)
		return;

	if (pPlayer->IsShieldDrawn())
		return;

	m_flTimeWeaponIdle = gpGlobals->curtime + 20;

	// Use IDLE
	SendWeaponAnim(ACT_VM_IDLE);
}


bool CKnife::Swing(int fFirst)
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	bool bDidHit = false;

	Vector vForward;
	AngleVectors(pPlayer->EyeAngles(), &vForward);
	Vector vecSrc = pPlayer->Weapon_ShootPosition();
	Vector vecEnd = vecSrc + vForward * 48;

	trace_t tr;
	UTIL_TraceLine(vecSrc, vecEnd, MASK_SOLID, pPlayer, COLLISION_GROUP_NONE, &tr);

	if (tr.fraction >= 1.0)
	{
		UTIL_TraceHull(vecSrc, vecEnd, head_hull_mins, head_hull_maxs, MASK_SOLID, pPlayer, COLLISION_GROUP_NONE, &tr);
		if (tr.fraction < 1.0)
		{
			CBaseEntity* pHit = tr.m_pEnt;
			if (!pHit || pHit->IsBSPModel())
				FindHullIntersection(vecSrc, tr, VEC_DUCK_HULL_MIN, VEC_DUCK_HULL_MAX, pPlayer);
			vecEnd = tr.endpos;
		}
	}

	// ---------------------------------------------------------
	// SWING (SLASH) LOGIC
	// ---------------------------------------------------------
	if (tr.fraction >= 1.0)
	{
		if (fFirst)
		{
			// MISS
			if (pPlayer->HasShield() == false)
			{
				m_iSwing = (m_iSwing + 1) % 2;

				SendWeaponAnim(ACT_VM_HITCENTER);

				m_flNextPrimaryAttack = gpGlobals->curtime + 0.35;
				m_flNextSecondaryAttack = gpGlobals->curtime + 0.5;
			}
			else
			{
				// Shield knife animation
				SendWeaponAnim(ACT_VM_HITCENTER);

				m_flNextPrimaryAttack = gpGlobals->curtime + 1;
				m_flNextSecondaryAttack = gpGlobals->curtime + 1.2;
			}

			m_flTimeWeaponIdle = gpGlobals->curtime + 2;

			CPASAttenuationFilter filter(this);
			filter.UsePredictionRules();
			EmitSound(filter, entindex(), "Weapon_Knife.Slash");
		}
	}
	else
	{
		// HIT
		bDidHit = true;

		if (pPlayer->HasShield() == false)
		{
			m_iSwing = (m_iSwing + 1) % 2;

			SendWeaponAnim(ACT_VM_HITCENTER);

			m_flNextPrimaryAttack = gpGlobals->curtime + 0.4;
			m_flNextSecondaryAttack = gpGlobals->curtime + 0.5;
		}
		else
		{
			SendWeaponAnim(ACT_VM_HITCENTER);

			m_flNextPrimaryAttack = gpGlobals->curtime + 1;
			m_flNextSecondaryAttack = gpGlobals->curtime + 1.2;
		}

		m_flTimeWeaponIdle = gpGlobals->curtime + 2;


#ifndef CLIENT_DLL
		float flVol = 1.0;
		int fHitWorld = true;

		CBaseEntity* pEntity = tr.m_pEnt;

		pPlayer->SetAnimation(PLAYER_ATTACK1);

		ClearMultiDamage();
		CTakeDamageInfo info(pPlayer, pPlayer, 20, DMG_BULLET | DMG_NEVERGIB);
		if ((m_flNextPrimaryAttack + 0.4 < gpGlobals->curtime))
			info.SetDamage(20);
		else
			info.SetDamage(15);

		CalculateMeleeDamageForce(&info, vForward, tr.endpos);
		pEntity->DispatchTraceAttack(info, vForward, &tr);
		ApplyMultiDamage();

		if (pEntity)
		{
			if (pEntity->Classify() != CLASS_PLAYER)
			{
				CPASAttenuationFilter filter(this);
				filter.UsePredictionRules();
				EmitSound(filter, entindex(), "Weapon_Knife.Hit");

				if (!pEntity->IsAlive())
					return true;
				else
					flVol = 0.1;

				fHitWorld = false;
			}
		}

		if (fHitWorld)
		{
			CPASAttenuationFilter filter(this);
			filter.UsePredictionRules();
			EmitSound(filter, entindex(), "Weapon_Knife.HitWall");
		}
#endif

		m_trHit = tr;
		SetThink(&CKnife::Smack);
		SetNextThink(gpGlobals->curtime + 0.2);
	}

	return bDidHit;
}


bool CKnife::Stab(int fFirst)
{
	CCSPlayer* pPlayer = GetPlayerOwner();

	bool bDidHit = false;
	trace_t tr;

	Vector vForward;
	AngleVectors(pPlayer->EyeAngles(), &vForward);
	Vector vecSrc = pPlayer->Weapon_ShootPosition();
	Vector vecEnd = vecSrc + vForward * 32;

	UTIL_TraceLine(vecSrc, vecEnd, MASK_SOLID, pPlayer, COLLISION_GROUP_NONE, &tr);
	if (tr.fraction >= 1.0)
	{
		UTIL_TraceHull(vecSrc, vecEnd, head_hull_mins, head_hull_maxs, MASK_SOLID, pPlayer, COLLISION_GROUP_NONE, &tr);
		if (tr.fraction < 1.0)
		{
			CBaseEntity* pHit = tr.m_pEnt;
			if (!pHit || pHit->IsBSPModel())
			{
				FindHullIntersection(vecSrc, tr, VEC_DUCK_HULL_MIN, VEC_DUCK_HULL_MAX, pPlayer);
			}
			vecEnd = tr.endpos;
		}
	}

	// ---------------------------------------------------------
	// STAB (RIGHT CLICK) LOGIC
	// ---------------------------------------------------------
	if (tr.fraction >= 1.0)
	{
		if (fFirst)
		{
			SendWeaponAnim(ACT_VM_MISSCENTER);

			m_flNextSecondaryAttack = gpGlobals->curtime + 1;
			m_flNextPrimaryAttack = gpGlobals->curtime + 1;

			CPASAttenuationFilter filter(this);
			filter.UsePredictionRules();
			EmitSound(filter, entindex(), "Weapon_Knife.Slash");
		}
	}
	else
	{
		// HIT
		bDidHit = true;

		SendWeaponAnim(ACT_VM_HITCENTER);

		m_flNextSecondaryAttack = gpGlobals->curtime + 1.1;
		m_flNextPrimaryAttack = gpGlobals->curtime + 1.1;


#ifndef CLIENT_DLL
		float flVol = 1.0;
		int fHitWorld = true;

		CBaseEntity* pEntity = tr.m_pEnt;
		pPlayer->SetAnimation(PLAYER_ATTACK1);

		float flDamage = 65.0f;

		if (pEntity && pEntity->IsPlayer())
		{
			Vector2D	vec2LOS;
			float		flDot;
			Vector      vMyForward = vForward;

			AngleVectors(pEntity->GetAbsAngles(), &vForward);
			vec2LOS = vMyForward.AsVector2D();
			Vector2DNormalize(vec2LOS);
			flDot = vec2LOS.Dot(vForward.AsVector2D());

			if (flDot > 0.80f)
				flDamage *= 3;
		}

		AngleVectors(pPlayer->EyeAngles(), &vForward);

		ClearMultiDamage();
		CTakeDamageInfo info(pPlayer, pPlayer, flDamage, DMG_BULLET | DMG_NEVERGIB);
		CalculateMeleeDamageForce(&info, vForward, tr.endpos);
		pEntity->DispatchTraceAttack(info, vForward, &tr);
		ApplyMultiDamage();

		if (pEntity)
		{
			if (pEntity->Classify() != CLASS_PLAYER)
			{
				CPASAttenuationFilter filter(this);
				filter.UsePredictionRules();
				EmitSound(filter, entindex(), "Weapon_Knife.Stab");

				if (!pEntity->IsAlive())
					return true;
				else
					flVol = 0.1;

				fHitWorld = false;

			}
		}

		if (fHitWorld)
		{
			CPASAttenuationFilter filter(this);
			filter.UsePredictionRules();
			EmitSound(filter, entindex(), "Weapon_Knife.HitWall");
		}

#endif

		m_trHit = tr;
		m_pTraceHitEnt = tr.m_pEnt;

		SetThink(&CKnife::Smack);
		SetNextThink(gpGlobals->curtime + 0.2);
	}
	return bDidHit;
}


bool CKnife::CanDrop()
{
	return false;
}