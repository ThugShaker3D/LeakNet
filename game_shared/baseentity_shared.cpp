//========= Copyright © 1996-2002, Valve LLC, All rights reserved. ============
//
// Purpose: 
//
// $NoKeywords: $
//=============================================================================

#include "cbase.h"

#include "decals.h"
#include "effect_dispatch_data.h"
#include "model_types.h"
#include "ammodef.h"
#include "takedamageinfo.h"
#include "shot_manipulator.h"
#include "ai_debug_shared.h"

#ifdef CLIENT_DLL
#include "c_te_effect_dispatch.h"
#else
#include "te_effect_dispatch.h"
#include "soundent.h"
#endif

//-----------------------------------------------------------------------------
// Purpose: Spawn some blood particles
//-----------------------------------------------------------------------------
void SpawnBlood( Vector vecSpot, const Vector &vecDir, int bloodColor, float flDamage )
{
	UTIL_BloodDrips( vecSpot, vecDir, bloodColor, ( int )flDamage );
}

// The player drives simulation of this entity
void CBaseEntity::SetPlayerSimulated( CBasePlayer *pOwner )
{
	m_bIsPlayerSimulated = true;
	pOwner->AddToPlayerSimulationList( this );
	m_hPlayerSimulationOwner = pOwner;
}

void CBaseEntity::UnsetPlayerSimulated( void )
{
	if ( m_hPlayerSimulationOwner != NULL )
	{
		m_hPlayerSimulationOwner->RemoveFromPlayerSimulationList( this );
	}
	m_hPlayerSimulationOwner = NULL;
	m_bIsPlayerSimulated = false;
}

//-----------------------------------------------------------------------------
// Purpose: 
// Output : Returns true on success, false on failure.
//-----------------------------------------------------------------------------
bool CBaseEntity::IsPlayerSimulated( void ) const
{
	return m_bIsPlayerSimulated;
}

//-----------------------------------------------------------------------------
// Purpose: 
// Output : CBasePlayer
//-----------------------------------------------------------------------------
CBasePlayer *CBaseEntity::GetSimulatingPlayer( void )
{
	return m_hPlayerSimulationOwner;
}

// position of eyes
Vector CBaseEntity::EyePosition( ) 
{ 
	return GetAbsOrigin() + m_vecViewOffset; 
}

const QAngle &CBaseEntity::EyeAngles()
{
	return GetAbsAngles();
}

const QAngle &CBaseEntity::LocalEyeAngles()
{
	return GetLocalAngles();
}

// position of ears
Vector CBaseEntity::EarPosition( ) 
{ 
	return EyePosition( ); 
}


//-----------------------------------------------------------------------------
// center point of entity
//-----------------------------------------------------------------------------
const Vector &CBaseEntity::WorldSpaceCenter( ) const 
{
	// Makes sure we don't re-use the same temp twice
	Vector &vecResult = AllocTempVector();

	if ( !IsBoundsDefinedInEntitySpace() )
	{
		VectorAdd( WorldAlignMins(), WorldAlignMaxs(), vecResult );
		vecResult *= 0.5f;
		vecResult += GetAbsOrigin();
	}
	else
	{
		// FIXME: Should we cache this off?
		if ( GetAbsAngles() == vec3_angle )
		{
			VectorAdd( EntitySpaceMins(), EntitySpaceMaxs(), vecResult );
			vecResult *= 0.5f;
			vecResult += GetAbsOrigin();
		}
		else
		{
			VectorTransform( EntitySpaceCenter(), EntityToWorldTransform(), vecResult );
		}
	}
	return vecResult;
}


//-----------------------------------------------------------------------------
// Selects a random point in the bounds given the normalized 0-1 bounds 
//-----------------------------------------------------------------------------
void CBaseEntity::RandomPointInBounds( const Vector &vecNormalizedMins, const Vector &vecNormalizedMaxs, Vector *pPoint) const
{
	float x = random->RandomFloat( vecNormalizedMins.x, vecNormalizedMaxs.x );
	float y = random->RandomFloat( vecNormalizedMins.y, vecNormalizedMaxs.y );
	float z = random->RandomFloat( vecNormalizedMins.z, vecNormalizedMaxs.z );

	if ( !IsBoundsDefinedInEntitySpace() )
	{
		pPoint->x = WorldAlignSize().x * x + WorldAlignMins().x;
		pPoint->y = WorldAlignSize().y * y + WorldAlignMins().y;
		pPoint->z = WorldAlignSize().z * z + WorldAlignMins().z;
		*pPoint += GetAbsOrigin();
	}
	else
	{
		Vector vecEntitySpace;
		vecEntitySpace.x = EntitySpaceSize().x * x + EntitySpaceMins().x;
		vecEntitySpace.y = EntitySpaceSize().y * y + EntitySpaceMins().y;
		vecEntitySpace.z = EntitySpaceSize().z * z + EntitySpaceMins().z;

		// FIXME: Should we cache this off?
		if ( GetAbsAngles() == vec3_angle )
		{
			VectorAdd( vecEntitySpace, GetAbsOrigin(), *pPoint );
		}
		else
		{
			VectorTransform( vecEntitySpace, EntityToWorldTransform(), *pPoint );
		}
	}
}


//-----------------------------------------------------------------------------
// Transforms an AABB measured in entity space to a box that surrounds it in world space
//-----------------------------------------------------------------------------
void CBaseEntity::EntityAABBToWorldAABB( const Vector &entityMins, const Vector &entityMaxs, Vector *pWorldMins, Vector *pWorldMaxs ) const
{
	if ( GetAbsAngles() == vec3_angle )
	{
		VectorAdd( entityMins, GetAbsOrigin(), *pWorldMins );
		VectorAdd( entityMaxs, GetAbsOrigin(), *pWorldMaxs );
	}
	else
	{
		TransformAABB( EntityToWorldTransform(), entityMins, entityMaxs, *pWorldMins, *pWorldMaxs );
	}
}

void CBaseEntity::WorldAABBToEntityAABB( const Vector &worldMins, const Vector &worldMaxs, Vector *pEntityMins, Vector *pEntityMaxs ) const
{
	if ( GetAbsAngles() == vec3_angle )
	{
		VectorSubtract( worldMins, GetAbsOrigin(), *pEntityMins );
		VectorSubtract( worldMaxs, GetAbsOrigin(), *pEntityMaxs );
	}
	else
	{
		ITransformAABB( EntityToWorldTransform(), worldMins, worldMaxs, *pEntityMins, *pEntityMaxs );
	}
}

void CBaseEntity::WorldSpaceAABB( Vector *pWorldMins, Vector *pWorldMaxs ) const
{
	if ( !IsBoundsDefinedInEntitySpace() )
	{
		VectorAdd( WorldAlignMins(), GetAbsOrigin(), *pWorldMins );
		VectorAdd( WorldAlignMaxs(), GetAbsOrigin(), *pWorldMaxs );
	}
	else
	{
		EntityAABBToWorldAABB( EntitySpaceMins(), EntitySpaceMaxs(), pWorldMins, pWorldMaxs ); 
	}
}

	
MoveType_t CBaseEntity::GetMoveType() const
{
	return m_MoveType;
}

MoveCollide_t CBaseEntity::GetMoveCollide() const
{
	return m_MoveCollide;
}

#if !defined( CLIENT_DLL )
#define CHANGE_FLAGS(flags,newFlags) { unsigned int old = flags; flags = (newFlags); gEntList.ReportEntityFlagsChanged( this, old, flags ); }
#else
#define CHANGE_FLAGS(flags,newFlags) (flags = (newFlags))
#endif

void CBaseEntity::AddFlag( int flags )
{
	CHANGE_FLAGS( m_fFlags, m_fFlags | flags );
}

void CBaseEntity::RemoveFlag( int flagsToRemove )
{
	CHANGE_FLAGS( m_fFlags, m_fFlags & ~flagsToRemove );
}

int	CBaseEntity::GetFlags( void ) const
{
	return m_fFlags;
}

void CBaseEntity::ClearFlags( void )
{
	CHANGE_FLAGS( m_fFlags, 0 );
}

void CBaseEntity::ToggleFlag( int flagToToggle )
{
	CHANGE_FLAGS( m_fFlags, m_fFlags ^ flagToToggle );
}


bool CBaseEntity::IsAlive( void )
{
	return m_lifeState == LIFE_ALIVE; 
}

//-----------------------------------------------------------------------------
// Purpose: 
// Input  : collisionGroup - 
// Output : Returns true on success, false on failure.
//-----------------------------------------------------------------------------
bool CBaseEntity::ShouldCollide( int collisionGroup, int contentsMask ) const
{
	if ( m_CollisionGroup == COLLISION_GROUP_DEBRIS )
	{
		if ( ! (contentsMask & CONTENTS_DEBRIS) )
			return false;
	}
	return true;
}

CBaseEntity	*CBaseEntity::GetOwnerEntity() const
{
	return m_hOwnerEntity.Get();
}

//-----------------------------------------------------------------------------
// Purpose: 
// Output : int
//-----------------------------------------------------------------------------
int CBaseEntity::GetPredictionRandomSeed( void )
{
	return m_nPredictionRandomSeed;
}



//-----------------------------------------------------------------------------
// Purpose: 
// Input  : seed - 
//-----------------------------------------------------------------------------
void CBaseEntity::SetPredictionRandomSeed( const CUserCmd *cmd )
{
	if ( !cmd )
	{
		m_nPredictionRandomSeed = -1;
		return;
	}

	m_nPredictionRandomSeed = ( cmd->random_seed );
}




CBasePlayer *CBaseEntity::GetPredictionPlayer( void )
{
	return m_pPredictionPlayer;
}

void CBaseEntity::SetPredictionPlayer( CBasePlayer *player )
{
	m_pPredictionPlayer = player;
}


//------------------------------------------------------------------------------
// Purpose : Base implimentation for entity handling decals
//------------------------------------------------------------------------------
void CBaseEntity::DecalTrace( trace_t *pTrace, char const *decalName )
{
	int index = decalsystem->GetDecalIndexForName( decalName );
	if ( index < 0 )
		return;

	Assert( pTrace->m_pEnt );

	CBroadcastRecipientFilter filter;
	te->Decal( filter, 0.0, &pTrace->endpos, &pTrace->startpos,
		pTrace->GetEntityIndex(), pTrace->hitbox, index );
}

//-----------------------------------------------------------------------------
// Purpose: Base handling for impacts against entities
//-----------------------------------------------------------------------------
void CBaseEntity::ImpactTrace( trace_t *pTrace, int iDamageType, char *pCustomImpactName )
{
	Assert( pTrace->m_pEnt );

	CBaseEntity *pEntity = pTrace->m_pEnt;
	surfacedata_t *pSurfaceData = physprops->GetSurfaceData( pTrace->surface.surfaceProps );
	int iMaterial = pSurfaceData->gameMaterial;
 
	// Build the impact data
	CEffectData data;
	data.m_vOrigin = pTrace->endpos;
	data.m_vStart = pTrace->startpos;
	data.m_nMaterial = iMaterial;
	data.m_nDamageType = iDamageType;
	data.m_nHitBox = pTrace->hitbox;
	data.m_nEntIndex = pEntity->entindex();

	// Send it on its way
	if ( !pCustomImpactName )
	{
		DispatchEffect( "Impact", data );
	}
	else
	{
		DispatchEffect( pCustomImpactName, data );
	}
}

//-----------------------------------------------------------------------------
// Purpose: returns the damage decal to use, given a damage type
// Input  : bitsDamageType - the damage type
// Output : the index of the damage decal to use
//-----------------------------------------------------------------------------
char const *CBaseEntity::DamageDecal( int bitsDamageType, int gameMaterial )
{
	if ( m_nRenderMode == kRenderTransAlpha )
		return "";

	if ( m_nRenderMode != kRenderNormal && gameMaterial == 'G' )
		return "BulletProof";

	// This will get translated at a lower layer based on game material
	return "Impact.Concrete";
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
int	CBaseEntity::GetIndexForContext( const char *pszContext )
{
	for ( int i = 0; i < m_aThinkFunctions.Size(); i++ )
	{
		if ( !strncmp( m_aThinkFunctions[i].m_pszContext, pszContext, MAX_CONTEXT_LENGTH ) )
			return i;
	}

	return NO_THINK_CONTEXT;
}

//-----------------------------------------------------------------------------
// Purpose: Get a fresh think context for this entity
//-----------------------------------------------------------------------------
int CBaseEntity::RegisterThinkContext( const char *szContext )
{
	int iIndex = GetIndexForContext( szContext );
	if ( iIndex != NO_THINK_CONTEXT )
		return iIndex;

	// Make a new think func
	thinkfunc_t sNewFunc;
	Q_memset( &sNewFunc, 0, sizeof( sNewFunc ) );
	sNewFunc.m_pfnThink = NULL;
	sNewFunc.m_nNextThinkTick = 0;
	sNewFunc.m_pszContext = szContext;

	// Insert it into our list
	return m_aThinkFunctions.AddToTail( sNewFunc );
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
BASEPTR	CBaseEntity::ThinkSet( BASEPTR func, float thinkTime, const char *szContext )
{
#if !defined( CLIENT_DLL )
#ifdef _DEBUG
#if defined( _WIN32 )
	COMPILE_TIME_ASSERT( sizeof(func) == 4 );
#endif // _WIN32
#endif
#endif

	// Old system?
	if ( !szContext )
	{
		m_pfnThink = func;
#if !defined( CLIENT_DLL )
#ifdef _DEBUG
		FunctionCheck( (void *)*((int *)((char *)this + ( offsetof(CBaseEntity,m_pfnThink)))), "BaseThinkFunc" ); 
#endif
#endif
		return m_pfnThink;
	}

	// Find the think function in our list, and if we couldn't find it, register it
	int iIndex = GetIndexForContext( szContext );
	if ( iIndex == NO_THINK_CONTEXT )
	{
		iIndex = RegisterThinkContext( szContext );
	}

	m_aThinkFunctions[ iIndex ].m_pfnThink = func;
#if !defined( CLIENT_DLL )
#ifdef _DEBUG
	//FunctionCheck( (void *)*((int *)((char *)this + ( offsetof(CBaseEntity,m_aThinkFunctions[ iIndex ].m_pfnThink)))), szContext ); 
#endif
#endif

	if ( thinkTime != 0 )
	{
		int thinkTick = ( thinkTime == TICK_NEVER_THINK ) ? TICK_NEVER_THINK : TIME_TO_TICKS( thinkTime );
		m_aThinkFunctions[ iIndex ].m_nNextThinkTick = thinkTick;
	}
	return func;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CBaseEntity::SetNextThink( float thinkTime, const char *szContext )
{
	int thinkTick = ( thinkTime == TICK_NEVER_THINK ) ? TICK_NEVER_THINK : TIME_TO_TICKS( thinkTime );

	// Are we currently in a think function with a context?
	int iIndex = 0;
	if ( !szContext )
	{
#ifdef _DEBUG
		if ( m_iCurrentThinkContext != NO_THINK_CONTEXT )
		{
			Msg( "Warning: Setting base think function within think context %s\n", m_aThinkFunctions[m_iCurrentThinkContext].m_pszContext );
		}
#endif

		// Old system
		m_nNextThinkTick = thinkTick;
		return;
	}
	else
	{
		// Find the think function in our list, and if we couldn't find it, register it
		iIndex = GetIndexForContext( szContext );
		if ( iIndex == NO_THINK_CONTEXT )
		{
			iIndex = RegisterThinkContext( szContext );
		}
	}

	// Old system
	m_aThinkFunctions[ iIndex ].m_nNextThinkTick = thinkTick;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
float CBaseEntity::GetNextThink( char *szContext )
{
	// Are we currently in a think function with a context?
	int iIndex = 0;
	if ( !szContext )
	{
#ifdef _DEBUG
		if ( m_iCurrentThinkContext != NO_THINK_CONTEXT )
		{
			Msg( "Warning: Getting base nextthink time within think context %s\n", m_aThinkFunctions[m_iCurrentThinkContext].m_pszContext );
		}
#endif

		if ( m_nNextThinkTick == TICK_NEVER_THINK )
			return TICK_NEVER_THINK;

		// Old system
		return TICK_RATE * (m_nNextThinkTick );
	}
	else
	{
		// Find the think function in our list
		iIndex = GetIndexForContext( szContext );
	}

	if ( m_aThinkFunctions[ iIndex ].m_nNextThinkTick == TICK_NEVER_THINK )
	{
		return TICK_NEVER_THINK;
	}
	return TICK_RATE * (m_aThinkFunctions[ iIndex ].m_nNextThinkTick );
}

int	CBaseEntity::GetNextThinkTick( char *szContext /*= NULL*/ )
{
	// Are we currently in a think function with a context?
	int iIndex = 0;
	if ( !szContext )
	{
#ifdef _DEBUG
		if ( m_iCurrentThinkContext != NO_THINK_CONTEXT )
		{
			Msg( "Warning: Getting base nextthink time within think context %s\n", m_aThinkFunctions[m_iCurrentThinkContext].m_pszContext );
		}
#endif

		if ( m_nNextThinkTick == TICK_NEVER_THINK )
			return TICK_NEVER_THINK;

		// Old system
		return m_nNextThinkTick;
	}
	else
	{
		// Find the think function in our list
		iIndex = GetIndexForContext( szContext );
	}

	if ( m_aThinkFunctions[ iIndex ].m_nNextThinkTick == TICK_NEVER_THINK )
	{
		return TICK_NEVER_THINK;
	}
	return m_aThinkFunctions[ iIndex ].m_nNextThinkTick;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
float CBaseEntity::GetLastThink( char *szContext )
{
	// Are we currently in a think function with a context?
	int iIndex = 0;
	if ( !szContext )
	{
#ifdef _DEBUG
		if ( m_iCurrentThinkContext != NO_THINK_CONTEXT )
		{
			Msg( "Warning: Getting base lastthink time within think context %s\n", m_aThinkFunctions[m_iCurrentThinkContext].m_pszContext );
		}
#endif
		// Old system
		return m_nLastThinkTick * TICK_RATE;
	}
	else
	{
		// Find the think function in our list
		iIndex = GetIndexForContext( szContext );
	}

	return m_aThinkFunctions[ iIndex ].m_nLastThinkTick * TICK_RATE;
}
	
int CBaseEntity::GetLastThinkTick( char *szContext /*= NULL*/ )
{
	// Are we currently in a think function with a context?
	int iIndex = 0;
	if ( !szContext )
	{
#ifdef _DEBUG
		if ( m_iCurrentThinkContext != NO_THINK_CONTEXT )
		{
			Msg( "Warning: Getting base lastthink time within think context %s\n", m_aThinkFunctions[m_iCurrentThinkContext].m_pszContext );
		}
#endif
		// Old system
		return m_nLastThinkTick;
	}
	else
	{
		// Find the think function in our list
		iIndex = GetIndexForContext( szContext );
	}

	return m_aThinkFunctions[ iIndex ].m_nLastThinkTick;
}

//-----------------------------------------------------------------------------
// Sets/Gets the next think based on context index
//-----------------------------------------------------------------------------
void CBaseEntity::SetNextThink( int nContextIndex, float thinkTime )
{
	int thinkTick = ( thinkTime == TICK_NEVER_THINK ) ? TICK_NEVER_THINK : TIME_TO_TICKS( thinkTime );

	if (nContextIndex < 0)
	{
		SetNextThink( thinkTime );
	}
	else
	{
		m_aThinkFunctions[nContextIndex].m_nNextThinkTick = thinkTick;
	}
}

void CBaseEntity::SetLastThink( int nContextIndex, float thinkTime )
{
	int thinkTick = ( thinkTime == TICK_NEVER_THINK ) ? TICK_NEVER_THINK : TIME_TO_TICKS( thinkTime );

	if (nContextIndex < 0)
	{
		m_nLastThinkTick = thinkTick;
	}
	else
	{
		m_aThinkFunctions[nContextIndex].m_nLastThinkTick = thinkTick;
	}
}

float CBaseEntity::GetNextThink( int nContextIndex ) const
{
	if (nContextIndex < 0)
		return m_nNextThinkTick * TICK_RATE;

	return m_aThinkFunctions[nContextIndex].m_nNextThinkTick * TICK_RATE; 
}

int	CBaseEntity::GetNextThinkTick( int nContextIndex ) const
{
	if (nContextIndex < 0)
		return m_nNextThinkTick;

	return m_aThinkFunctions[nContextIndex].m_nNextThinkTick; 
}

int CBaseEntity::GetEFlags() const
{
	return m_iEFlags;
}

void CBaseEntity::SetEFlags( int iEFlags )
{
	m_iEFlags = iEFlags;
}

//-----------------------------------------------------------------------------
// Purpose: My physics object has been updated, react or extract data
//-----------------------------------------------------------------------------
void CBaseEntity::VPhysicsUpdate( IPhysicsObject *pPhysics )
{
	switch( GetMoveType() )
	{
	case MOVETYPE_VPHYSICS:
		{
			Vector origin;
			QAngle angles;

			pPhysics->GetPosition( &origin, &angles );

			if ( !IsFinite( angles.x ) || !IsFinite( angles.y ) || !IsFinite( angles.z ) )
			{
				Msg( "Infinite values from vphysics!\n" );
			}

			SetAbsOrigin( origin );
			SetAbsAngles( angles );

#ifndef CLIENT_DLL 
			engine->RelinkEntity( pev, true );
			PhysicsRelinkChildren();
#else
			Relink();
#endif
		}
	break;

	case MOVETYPE_STEP:
		break;

	case MOVETYPE_PUSH:
#ifndef CLIENT_DLL
		VPhysicsUpdatePusher( pPhysics );
#endif
	break;
	}
}

//-----------------------------------------------------------------------------
// Purpose: Init this object's physics as a static
//-----------------------------------------------------------------------------
IPhysicsObject *CBaseEntity::VPhysicsInitStatic( void )
{
	if ( !VPhysicsInitSetup() )
		return NULL;

#ifndef CLIENT_DLL
	// If this entity has a move parent, it needs to be shadow, not static
	if ( GetMoveParent() )
	{
		// must be SOLID_VPHYSICS if in hierarchy to solve collisions correctly
		if ( GetSolid() == SOLID_BSP )
		{
			SetSolid( SOLID_VPHYSICS );
		}

		return VPhysicsInitShadow( false, false );
	}
#endif

	// No physics
	if ( GetSolid() == SOLID_NONE )
		return NULL;

	// create a static physics objct
	IPhysicsObject *pPhysicsObject = NULL;
	if ( GetSolid() == SOLID_BBOX )
	{
		pPhysicsObject = PhysModelCreateBox( this, WorldAlignMins(), WorldAlignMaxs(), GetAbsOrigin(), true );
	}
	else
	{
		pPhysicsObject = PhysModelCreateUnmoveable( this, GetModelIndex(), GetAbsOrigin(), GetAbsAngles() );
	}
	VPhysicsSetObject( pPhysicsObject );
	return pPhysicsObject;
}

//-----------------------------------------------------------------------------
// Purpose: 
// Input  : *pPhysics - 
//-----------------------------------------------------------------------------
void CBaseEntity::VPhysicsSetObject( IPhysicsObject *pPhysics )
{
	if ( m_pPhysicsObject && pPhysics )
	{
		// ARRGH!
#ifdef CLIENT_DLL
		Warning( "Overwriting physics object for %s\n", GetClassName() );
#else
		Warning( "Overwriting physics object for %s\n", GetClassname() );
#endif
	}
	m_pPhysicsObject = pPhysics;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
void CBaseEntity::VPhysicsDestroyObject( void )
{
	if ( m_pPhysicsObject )
	{
#ifndef CLIENT_DLL
		PhysRemoveShadow( this );
#endif
		PhysDestroyObject( m_pPhysicsObject );
		m_pPhysicsObject = NULL;
	}
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
bool CBaseEntity::VPhysicsInitSetup()
{
#ifndef CLIENT_DLL
	// don't support logical ents
	if ( !pev || IsMarkedForDeletion() )
		return false;
#endif

	// If this entity already has a physics object, then it should have been deleted prior to making this call.
	Assert(!m_pPhysicsObject);
	VPhysicsDestroyObject();

	// make sure absorigin / absangles are correct
	Relink();

	return true;
}

//-----------------------------------------------------------------------------
// Purpose: This creates a normal vphysics simulated object
//			physics alone determines where it goes (gravity, friction, etc)
//			and the entity receives updates from vphysics.  SetAbsOrigin(), etc do not affect the object!
//-----------------------------------------------------------------------------
IPhysicsObject *CBaseEntity::VPhysicsInitNormal( SolidType_t solidType, int nSolidFlags, bool createAsleep, solid_t *pSolid )
{
	if ( !VPhysicsInitSetup() )
		return NULL;

	// NOTE: This has to occur before PhysModelCreate because that call will
	// call back into VPhysicsCollisionFilter, which uses solidtype.
	SetSolid( solidType );
	SetSolidFlags( nSolidFlags );

	// No physics
	if ( solidType == SOLID_NONE )
	{
		Relink();
		return NULL;
	}

	// create a normal physics object
	IPhysicsObject *pPhysicsObject = PhysModelCreate( this, GetModelIndex(), GetAbsOrigin(), GetAbsAngles(), pSolid );
	if ( pPhysicsObject )
	{
		VPhysicsSetObject( pPhysicsObject );
		SetMoveType( MOVETYPE_VPHYSICS );

		if ( !createAsleep )
		{
			pPhysicsObject->Wake();
		}
		Relink();
	}

	return pPhysicsObject;
}

//-----------------------------------------------------------------------------
// Purpose: 
//-----------------------------------------------------------------------------
bool CBaseEntity::CreateVPhysics()
{
	return false;
}

bool CBaseEntity::IsStandable() const
{
	if (GetSolidFlags() & FSOLID_NOT_STANDABLE) 
		return false;

	if ( GetSolid() == SOLID_BSP || GetSolid() == SOLID_VPHYSICS || GetSolid() == SOLID_BBOX )
		return true;

	return IsBSPModel( ); 
}

bool CBaseEntity::IsBSPModel() const
{
	if ( GetSolid() == SOLID_BSP )
		return true;
	
	const model_t *model = modelinfo->GetModel( GetModelIndex() );

	if ( GetSolid() == SOLID_VPHYSICS && modelinfo->GetModelType( model ) == mod_brush )
		return true;

	return false;
}

bool CBaseEntity::IsSimulatedEveryTick() const
{
	return m_bSimulatedEveryTick;
}

bool CBaseEntity::IsAnimatedEveryTick() const
{
	return m_bAnimatedEveryTick;
}

void CBaseEntity::SetSimulatedEveryTick( bool sim )
{
	m_bSimulatedEveryTick = sim;
}

void CBaseEntity::SetAnimatedEveryTick( bool anim )
{
	m_bAnimatedEveryTick = anim;
}

float CBaseEntity::GetAnimTime() const
{
	return m_flAnimTime;
}

float CBaseEntity::GetSimulationTime() const
{
	return m_flSimulationTime;
}

void CBaseEntity::SetAnimTime( float at )
{
	m_flAnimTime = at;
}

void CBaseEntity::SetSimulationTime( float st )
{
	m_flSimulationTime = st;
}

/*
================
FireBullets

Go to the trouble of combining multiple pellets into a single damage call.
================
*/

void CBaseEntity::FireBullets( int cShots, const Vector &vecSrc,
	const Vector &vecDirShooting, const Vector &vecSpread, float flDistance,
	int iAmmoType, int iTracerFreq, int firingEntID, int attachmentID,
	int iDamage, CBaseEntity *pAttacker, bool bFirstShotAccurate )
{
	static int	tracerCount;
	bool		tracer;
	trace_t		tr;
	CAmmoDef *pAmmoDef = GetAmmoDef();
	int			nDamageType = pAmmoDef->DamageType( iAmmoType );
	bool		bHitWater = false;

	if ( pAttacker == NULL )
	{
		pAttacker = this;  // the default attacker is ourselves
	}

	ClearMultiDamage();
	g_MultiDamage.SetDamageType( nDamageType | DMG_NEVERGIB );

	//-----------------------------------------------------
	// Set up our shot manipulator.
	//-----------------------------------------------------
	CShotManipulator Manipulator( vecDirShooting );

	for ( int iShot = 0; iShot < cShots; iShot++ )
	{
		Vector vecDir;
		Vector vecEnd;

		// If we're firing multiple shots, and the first shot has to be bang on target, ignore spread
		if ( iShot == 0 && cShots > 1 && bFirstShotAccurate )
		{
			vecDir = Manipulator.GetShotDirection();
		}
		else
		{
			vecDir = Manipulator.ApplySpread( vecSpread );
		}

		vecEnd = vecSrc + vecDir * flDistance;

		AI_TraceLine( vecSrc, vecEnd, MASK_SHOT, this, COLLISION_GROUP_NONE, &tr );

#if 0
		if ( Classify() == CLASS_COMBINE || Classify() == CLASS_MILITARY || Classify() == CLASS_METROPOLICE )
		{
			NDebugOverlay::Line( vecSrc, tr.endpos, 255, 0, 0, false, 0.5 );
		}
		else if ( IsPlayer() )
		{
			NDebugOverlay::Line( vecSrc, tr.endpos, 0, 0, 255, false, 0.5 );
		}
		else
		{
			NDebugOverlay::Line( vecSrc, tr.endpos, 0, 255, 0, false, 0.5 );
		}
#endif

		// Now hit all triggers along the ray that respond to shots...
		// Clip the ray to the first collided solid returned from traceline
		CTakeDamageInfo triggerInfo( pAttacker, pAttacker, iDamage, nDamageType );
		CalculateBulletDamageForce( &triggerInfo, iAmmoType, vecDir, tr.endpos );
#ifdef GAME_DLL
		TraceAttackToTriggers( triggerInfo, tr.startpos, tr.endpos, vecDir );
#endif // GAME_DLL

		tracer = false;
		if ( iTracerFreq != 0 && ( tracerCount++ % iTracerFreq ) == 0 )
		{
			Vector vecTracerSrc = vec3_origin;

			if ( IsPlayer() )
			{// adjust tracer position for player
				Vector forward, right;
				CBasePlayer *pPlayer = ToBasePlayer( this );
				pPlayer->EyeVectors( &forward, &right, NULL );
				vecTracerSrc = vecSrc + Vector( 0, 0, -4 ) + right * 2 + forward * 16;
			}
			else
			{
				vecTracerSrc = vecSrc;
			}

			if ( iTracerFreq != 1 )		// guns that always trace also always decal
			{
				tracer = true;
			}

			MakeTracer( vecTracerSrc, tr, pAmmoDef->TracerType( iAmmoType ) );
		}

		// Make sure given a valid bullet type
		if ( iAmmoType == -1 )
		{
			Msg( "ERROR: Undefined ammo type!\n" );
			return;
		}

		// do damage, paint decals
		if ( tr.fraction != 1.0 )
		{
			CBaseEntity *pEntity = tr.m_pEnt;

#ifdef GAME_DLL
			CSoundEnt::InsertSound( SOUND_BULLET_IMPACT, tr.endpos, 200, 0.2, this );
#endif // GAME_DLL

			//See if the bullet ended up underwater
			if ( enginetrace->GetPointContents( tr.endpos ) & CONTENTS_WATER )
			{
				trace_t	waterTrace;

				//Trace again with water enabled
				AI_TraceLine( vecSrc, vecEnd, ( MASK_SHOT | CONTENTS_WATER ), this, COLLISION_GROUP_NONE, &waterTrace );

				//See if this is the point we entered
				if ( enginetrace->GetPointContents( waterTrace.endpos - Vector( 0, 0, 0.1f ) ) & CONTENTS_WATER )
				{
					CEffectData	data;

					data.m_vOrigin = waterTrace.endpos;
					data.m_vNormal = waterTrace.plane.normal;
					data.m_flScale = random->RandomFloat( 4.0f, 8.0f );

					DispatchEffect( "gunshotsplash", data );
					bHitWater = true;
				}
			}

			if ( iDamage )
			{
				// Damage specified by function parameter
				CTakeDamageInfo dmgInfo( this, pAttacker, iDamage, nDamageType | ( ( iDamage > 16 ) ? DMG_ALWAYSGIB : DMG_NEVERGIB ) );
				CalculateBulletDamageForce( &dmgInfo, iAmmoType, vecDir, tr.endpos );
				pEntity->DispatchTraceAttack( dmgInfo, vecDir, &tr );

				if ( bHitWater == false )
				{
					UTIL_ImpactTrace( &tr, pAmmoDef->DamageType( iAmmoType ) );
				}
			}
			else
			{
				// Damage is taken from the ammo type.
				float flDamage;

				if ( pAmmoDef->DamageType( iAmmoType ) & DMG_SNIPER )
				{
					// If this damage is from a SNIPER, we do damage based on what the bullet
					// HITS, not who fired it. All other bullets have their damage values
					// arranged according to the owner of the bullet, not the recipient.
					if ( pEntity->IsPlayer() )
					{
						// Player
						flDamage = pAmmoDef->PlrDamage( iAmmoType );
					}
					else
					{
						// NPC or breakable
						flDamage = pAmmoDef->NPCDamage( iAmmoType );
					}
				}
				else
				{
					if ( IsPlayer() )
					{
						flDamage = pAmmoDef->PlrDamage( iAmmoType );
					}
					else
					{
						flDamage = pAmmoDef->NPCDamage( iAmmoType );
					}
				}

				CTakeDamageInfo dmgInfo( pAttacker, pAttacker, flDamage, nDamageType );
				CalculateBulletDamageForce( &dmgInfo, iAmmoType, vecDir, tr.endpos );
				pEntity->DispatchTraceAttack( dmgInfo, vecDir, &tr );

//#ifdef GAME_DLL
				if ( bHitWater == false )
				{
					//!!!HACKHACK E3 2002 (sjb)
					// The gunship wants a large impact effect.
					/*if ( Classify() == CLASS_COMBINE_GUNSHIP )
					{
						UTIL_ImpactTrace( &tr, pAmmoDef->DamageType( iAmmoType ), "ImpactGunship" );
					}
					else
					{*/
						UTIL_ImpactTrace( &tr, pAmmoDef->DamageType( iAmmoType ) );
					//}

					DoCustomImpactEffect( tr );
				}
//#endif // GAME_DLL
			}
		}
		// make bullet trails
		//FIXME: Removed for E3 - jdw
		//UTIL_BubbleTrail( vecSrc, tr.endpos, (flDistance * tr.fraction) / 64.0 );
	}

	ApplyMultiDamage();
}

void CBaseEntity::DispatchTraceAttack( const CTakeDamageInfo &info, const Vector &vecDir, trace_t *ptr )
{
#ifdef GAME_DLL
	// Make sure our damage filter allows the damage.
	if ( !PassesDamageFilter( info.GetAttacker() ) )
	{
		return;
	}
#endif // GAME_DLL

	TraceAttack( info, vecDir, ptr );

}

void CBaseEntity::TraceAttack( const CTakeDamageInfo &info, const Vector &vecDir, trace_t *ptr )
{
	Vector vecOrigin = ptr->endpos - vecDir * 4;

	if ( m_takedamage )
	{
		AddMultiDamage( info, this );

		int blood = BloodColor();

		if ( blood != DONT_BLEED )
		{
			SpawnBlood( vecOrigin, vecDir, blood, info.GetDamage() );// a little surface blood.
			TraceBleed( info.GetDamage(), vecDir, ptr, info.GetDamageType() );
		}
	}
}

//-----------------------------------------------------------------------------
// Purpose: Virtual function allows entities to handle tracer presentation
//			as they see fit.
//
// Input  : vecTracerSrc - the point at which to start the tracer (not always the
//			same spot as the traceline!
//
//			tr - the entire trace result for the shot.
//
// Output :
//-----------------------------------------------------------------------------
void CBaseEntity::MakeTracer( const Vector &vecTracerSrc, const trace_t &tr, int iTracerType )
{
	CPASFilter filter( vecTracerSrc );

	switch ( iTracerType )
	{
	case TRACER_LINE:
	{
		UTIL_Tracer( vecTracerSrc, tr.endpos, entindex() );
	}
	break;
	}
}

int CBaseEntity::BloodColor()
{
	return DONT_BLEED; 
}

void CBaseEntity::TraceBleed( float flDamage, const Vector &vecDir, trace_t *ptr, int bitsDamageType )
{
	if ((BloodColor() == DONT_BLEED) || (BloodColor() == BLOOD_COLOR_MECH))
	{
		return;
	}

	if (flDamage == 0)
		return;

	if (! (bitsDamageType & (DMG_CRUSH | DMG_BULLET | DMG_SLASH | DMG_BLAST | DMG_CLUB)))
		return;

	// make blood decal on the wall!
	trace_t Bloodtr;
	Vector vecTraceDir;
	float flNoise;
	int cCount;
	int i;

#ifdef GAME_DLL
	if ( !IsAlive() )
	{
		// dealing with a dead npc.
		if ( m_iMaxHealth <= 0 )
		{
			// no blood decal for a npc that has already decalled its limit.
			return;
		}
		else
		{
			m_iMaxHealth -= 1;
		}
	}
#endif

	if (flDamage < 10)
	{
		flNoise = 0.1;
		cCount = 1;
	}
	else if (flDamage < 25)
	{
		flNoise = 0.2;
		cCount = 2;
	}
	else
	{
		flNoise = 0.3;
		cCount = 4;
	}

	for ( i = 0 ; i < cCount ; i++ )
	{
		vecTraceDir = vecDir * -1;// trace in the opposite direction the shot came from (the direction the shot is going)

		vecTraceDir.x += random->RandomFloat( -flNoise, flNoise );
		vecTraceDir.y += random->RandomFloat( -flNoise, flNoise );
		vecTraceDir.z += random->RandomFloat( -flNoise, flNoise );

		AI_TraceLine( ptr->endpos, ptr->endpos + vecTraceDir * -172, MASK_SOLID_BRUSHONLY, this, COLLISION_GROUP_NONE, &Bloodtr);

		if ( Bloodtr.fraction != 1.0 )
		{
			UTIL_BloodDecalTrace( &Bloodtr, BloodColor() );
		}
	}
}


