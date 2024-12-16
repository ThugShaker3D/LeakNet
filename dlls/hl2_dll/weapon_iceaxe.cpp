//========= Copyright © 1996-2001, Valve LLC, All rights reserved. ============
//
// Purpose:		Ice Axe - all purpose pointy beating stick
//
// $NoKeywords: $
//=============================================================================

#include "cbase.h"
#include "basehlcombatweapon.h"
#include "player.h"
#include "gamerules.h"
#include "ammodef.h"
#include "mathlib.h"
#include "in_buttons.h"
#include "soundent.h"
#include "BaseBludgeonWeapon.h"
#include "vstdlib/random.h"
#include "npcevent.h"

#define	ICEAXE_RANGE	60
#define	ICEAXE_REFIRE	0.25f

ConVar    sk_plr_dmg_iceaxe			( "sk_plr_dmg_iceaxe","0");
ConVar    sk_npc_dmg_iceaxe			( "sk_npc_dmg_iceaxe","0");

//-----------------------------------------------------------------------------
// CWeaponIceAxe
//-----------------------------------------------------------------------------

class CWeaponIceAxe : public CBaseHLBludgeonWeapon
{
public:
	DECLARE_CLASS( CWeaponIceAxe, CBaseHLBludgeonWeapon );

	DECLARE_SERVERCLASS();

	CWeaponIceAxe();

	float		GetRange( void )		{	return	ICEAXE_RANGE;	}
	float		GetFireRate( void )		{	return	ICEAXE_REFIRE;	}

//	void		ImpactSound( bool isWorld )	{	return;	}
	void		ImpactSound( bool isWorld );

	void		AddViewKick( void );
	float		GetDamageForActivity( Activity hitActivity );
	DECLARE_ACTTABLE();
	
	void Operator_HandleAnimEvent( animevent_t *pEvent, CBaseCombatCharacter *pOperator );
};

IMPLEMENT_SERVERCLASS_ST(CWeaponIceAxe, DT_WeaponIceAxe)
END_SEND_TABLE()

LINK_ENTITY_TO_CLASS( weapon_iceaxe, CWeaponIceAxe );
PRECACHE_WEAPON_REGISTER( weapon_iceaxe );

acttable_t CWeaponIceAxe::m_acttable[] =
{
        { ACT_MELEE_ATTACK1, ACT_MELEE_ATTACK_SWING, true },
};

IMPLEMENT_ACTTABLE(CWeaponIceAxe);

//-----------------------------------------------------------------------------
// Constructor
//-----------------------------------------------------------------------------
CWeaponIceAxe::CWeaponIceAxe( void )
{
}

//-----------------------------------------------------------------------------
// Purpose: Get the damage amount for the animation we're doing
// Input  : hitActivity - currently played activity
// Output : Damage amount
//-----------------------------------------------------------------------------
float CWeaponIceAxe::GetDamageForActivity( Activity hitActivity )
{
	if ( ( GetOwner() != NULL ) && ( GetOwner()->IsPlayer() ) )
		return sk_plr_dmg_iceaxe.GetFloat();
	
	return sk_npc_dmg_iceaxe.GetFloat();
}

//-----------------------------------------------------------------------------
// Purpose: Add in a view kick for this weapon
//-----------------------------------------------------------------------------
void CWeaponIceAxe::AddViewKick( void )
{
	CBasePlayer *pPlayer  = ToBasePlayer( GetOwner() );;
	
	if ( pPlayer == NULL )
		return;

	QAngle punchAng;

	punchAng.x = random->RandomFloat( 2.0f, 4.0f );
	punchAng.y = random->RandomFloat( -2.0f, -1.0f );
	punchAng.z = 0.0f;

	pPlayer->ViewPunch( punchAng ); 
}

//-----------------------------------------------------------------------------
// Purpose: Play the impact sound
// Input  : isWorld - whether the hit was for the world or an entity
//-----------------------------------------------------------------------------
void CWeaponIceAxe::ImpactSound( bool isWorld )
{
	char* shootsound = isWorld ? "Weapon_IceAxe.Melee_HitWorld" : "Weapon_IceAxe.Melee_Hit";
	CPASAttenuationFilter filter( GetOwner(), 105 );
	if ( IsPredicted() )
	{
		filter.UsePredictionRules();
	}
	EmitSound( filter, entindex(), shootsound, NULL, 0.0f );
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CWeaponIceAxe::Operator_HandleAnimEvent( animevent_t *pEvent, CBaseCombatCharacter *pOperator )
{
	switch( pEvent->event )
	{
		case EVENT_WEAPON_MELEE_HIT:
		{
			Vector vecShootOrigin = pOperator->Weapon_ShootPosition();
			CBaseEntity *pHurt = pOperator->CheckTraceHullAttack( 70, Vector(-16,-16,-16), Vector(16,16,16), sk_npc_dmg_iceaxe.GetFloat(), DMG_CLUB );
			
			// did I hit someone?
			if ( pHurt )
			{
				// play sound
				WeaponSound( MELEE_HIT );
				// punch angles
				// do effect?
			}
			else
			{
				WeaponSound( MELEE_MISS );
			}
		}
		break;
		default:
			BaseClass::Operator_HandleAnimEvent( pEvent, pOperator );
			break;
	}
}