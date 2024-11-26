#if !defined( STUDIO_V36_H )
#define STUDIO_V36_H

#include "mathlib/vector.h"
#include "studio.h"

// sequence descriptions
struct mstudioseqdesc_v36_t
{
	int					szlabelindex;
	inline char *const pszLabel( void ) const { return ( ( char * )this ) + szlabelindex; }

	int					szactivitynameindex;
	inline char *const pszActivityName( void ) const { return ( ( char * )this ) + szactivitynameindex; }

	int					flags;		// looping/non-looping flags

	int					activity;	// initialized at loadtime to game DLL values
	int					actweight;

	int					numevents;
	int					eventindex;
	inline mstudioevent_t *pEvent( int i ) const { return ( mstudioevent_t * )( ( ( byte * )this ) + eventindex ) + i; };

	Vector				bbmin;		// per sequence bounding box
	Vector				bbmax;

	int					numblends;

	int					anim[MAXSTUDIOBLENDS][MAXSTUDIOBLENDS];	// animation number

	int					movementindex;	// [blend] float array for blended movement
	int					groupsize[2];
	int					paramindex[2];	// X, Y, Z, XR, YR, ZR
	float				paramstart[2];	// local (0..1) starting value
	float				paramend[2];	// local (0..1) ending value
	int					paramparent;

	int					seqgroup;		// sequence group for demand loading

	float				fadeintime;		// ideal cross fate in time (0.2 default)
	float				fadeouttime;	// ideal cross fade out time (0.2 default)

	int					entrynode;		// transition node at entry
	int					exitnode;		// transition node at exit
	int					nodeflags;		// transition rules

	float				entryphase;		// used to match entry gait
	float				exitphase;		// used to match exit gait

	float				lastframe;		// frame that should generation EndOfSequence

	int					nextseq;		// auto advancing sequences
	int					pose;			// index of delta animation between end and nextseq

	int					numikrules;

	int					numautolayers;	//
	int					autolayerindex;
	inline mstudioautolayer_t *pAutolayer( int i ) const { return ( mstudioautolayer_t * )( ( ( byte * )this ) + autolayerindex ) + i; };

	int					weightlistindex;
	float *pBoneweight( int i ) const { return ( ( float * )( ( ( byte * )this ) + weightlistindex ) + i ); };
	float				weight( int i ) const { return *( pBoneweight( i ) ); };

	int					posekeyindex;
	float *pPoseKey( int iParam, int iAnim ) const { return ( float * )( ( ( byte * )this ) + posekeyindex ) + iParam * groupsize[0] + iAnim; }
	float				poseKey( int iParam, int iAnim ) const { return *( pPoseKey( iParam, iAnim ) ); }

	int					numiklocks;
	int					iklockindex;
	inline mstudioiklock_t *pIKLock( int i ) const { return ( mstudioiklock_t * )( ( ( byte * )this ) + iklockindex ) + i; };

	// Key values
	int					keyvalueindex;
	int					keyvaluesize;
	inline const char *KeyValueText( void ) const { return keyvaluesize != 0 ? ( ( char * )this ) + keyvalueindex : NULL; }

	int					unused[3];		// remove/add as appropriate (grow back to 8 ints on version change!)
};

struct studiohdr_v36_t
{
	int					id;
	int					version;

	long				checksum;		// this has to be the same in the phy and vtx files to load!

	char				name[64];
	int					length;


	Vector				eyeposition;	// ideal eye position

	Vector				illumposition;	// illumination center

	Vector				hull_min;			// ideal movement hull size
	Vector				hull_max;

	Vector				view_bbmin;			// clipping bounding box
	Vector				view_bbmax;

	int					flags;

	int					numbones;			// bones
	int					boneindex;
	inline mstudiobone_t *pBone( int i ) const { return ( mstudiobone_t * )( ( ( byte * )this ) + boneindex ) + i; };

	int					numbonecontrollers;		// bone controllers
	int					bonecontrollerindex;
	inline mstudiobonecontroller_t *pBonecontroller( int i ) const { return ( mstudiobonecontroller_t * )( ( ( byte * )this ) + bonecontrollerindex ) + i; };

	int					numhitboxsets;
	int					hitboxsetindex;



	// Look up hitbox set by index
	mstudiohitboxset_t *pHitboxSet( int i ) const
	{
		return ( mstudiohitboxset_t * )( ( ( byte * )this ) + hitboxsetindex ) + i;
	};

	// Calls through to hitbox to determine size of specified set
	inline mstudiobbox_t *pHitbox( int i, int set ) const
	{
		mstudiohitboxset_t const *s = pHitboxSet( set );
		if ( !s )
			return NULL;

		return s->pHitbox( i );
	};

	// Calls through to set to get hitbox count for set
	inline int			iHitboxCount( int set ) const
	{
		mstudiohitboxset_t const *s = pHitboxSet( set );
		if ( !s )
			return 0;

		return s->numhitboxes;
	};

	/*
	int					numhitboxes;			// complex bounding boxes
	int					hitboxindex;
	inline mstudiobbox_t *pHitbox( int i ) const { return (mstudiobbox_t *)(((byte *)this) + hitboxindex) + i; };
	*/

	int					numanim;			// animations/poses
	int					animdescindex;		// animation descriptions
	inline mstudioanimdesc_t *pAnimdesc( int i ) const { return ( mstudioanimdesc_t * )( ( ( byte * )this ) + animdescindex ) + i; };

	int					numseq;				// sequences
	int					seqindex;
	inline mstudioseqdesc_v36_t *pSeqdesc( int i ) const { if ( i < 0 || i >= numseq ) i = 0; return ( mstudioseqdesc_v36_t * )( ( ( byte * )this ) + seqindex ) + i; };
	int					sequencesindexed;	// initialization flag - have the sequences been indexed?

	int					numseqgroups;		// demand loaded sequences
	int					seqgroupindex;

	int					numtextures;		// raw textures
	int					textureindex;
	inline mstudiotexture_t *pTexture( int i ) const { return ( mstudiotexture_t * )( ( ( byte * )this ) + textureindex ) + i; };

	int					numcdtextures;		// raw textures search paths
	int					cdtextureindex;
	inline char *pCdtexture( int i ) const { return ( ( ( char * )this ) + *( ( int * )( ( ( byte * )this ) + cdtextureindex ) + i ) ); };

	int					numskinref;			// replaceable textures tables
	int					numskinfamilies;
	int					skinindex;
	inline short *pSkinref( int i ) const { return ( short * )( ( ( byte * )this ) + skinindex ) + i; };

	int					numbodyparts;
	int					bodypartindex;
	inline mstudiobodyparts_t *pBodypart( int i ) const { return ( mstudiobodyparts_t * )( ( ( byte * )this ) + bodypartindex ) + i; };

	int					numattachments;		// queryable attachable points
	int					attachmentindex;
	inline mstudioattachment_t *pAttachment( int i ) const { return ( mstudioattachment_t * )( ( ( byte * )this ) + attachmentindex ) + i; };

	int					numtransitions;		// animation node to animation node transition graph
	int					transitionindex;
	inline byte *pTransition( int i ) const { return ( byte * )( ( ( byte * )this ) + transitionindex ) + i; };

	int					numflexdesc;
	int					flexdescindex;
	inline mstudioflexdesc_t *pFlexdesc( int i ) const { return ( mstudioflexdesc_t * )( ( ( byte * )this ) + flexdescindex ) + i; };

	int					numflexcontrollers;
	int					flexcontrollerindex;
	inline mstudioflexcontroller_t *pFlexcontroller( int i ) const { return ( mstudioflexcontroller_t * )( ( ( byte * )this ) + flexcontrollerindex ) + i; };

	int					numflexrules;
	int					flexruleindex;
	inline mstudioflexrule_t *pFlexRule( int i ) const { return ( mstudioflexrule_t * )( ( ( byte * )this ) + flexruleindex ) + i; };

	int					numikchains;
	int					ikchainindex;
	inline mstudioikchain_t *pIKChain( int i ) const { return ( mstudioikchain_t * )( ( ( byte * )this ) + ikchainindex ) + i; };

	int					nummouths;
	int					mouthindex;
	inline mstudiomouth_t *pMouth( int i ) const { return ( mstudiomouth_t * )( ( ( byte * )this ) + mouthindex ) + i; };

	int					numposeparameters;
	int					poseparamindex;
	inline mstudioposeparamdesc_t *pPoseParameter( int i ) const { return ( mstudioposeparamdesc_t * )( ( ( byte * )this ) + poseparamindex ) + i; };

	int					surfacepropindex;
	inline char *const pszSurfaceProp( void ) const { return ( ( char * )this ) + surfacepropindex; }

	// Key values
	int					keyvalueindex;
	int					keyvaluesize;
	inline const char *KeyValueText( void ) const { return keyvaluesize != 0 ? ( ( char * )this ) + keyvalueindex : NULL; }

	int					numikautoplaylocks;
	int					ikautoplaylockindex;
	inline mstudioiklock_t *pIKAutoplayLock( int i ) const { return ( mstudioiklock_t * )( ( ( byte * )this ) + ikautoplaylockindex ) + i; };

	float				mass;				// The collision model mass that jay wanted
	int					contents;
	int					unused[9];		// remove as appropriate
};

#endif
