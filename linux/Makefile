#
# Half-life Makefile for x86 Linux
#
# Feb 2001 by Leon Hartwig (hartwig@valvesoftware.com)
#

SOURCE_DIR=..
BUILD_DIR=.

ENGINE_SRC_DIR=$(SOURCE_DIR)/engine
COMMON_SRC_DIR=$(SOURCE_DIR)/common
GAME_SHARED_SRC_DIR=$(SOURCE_DIR)/game_shared
PUBLIC_SRC_DIR=$(SOURCE_DIR)/public
DBG_SRC_DIR=$(SOURCE_DIR)/dbg
TIER0_SRC_DIR=$(SOURCE_DIR)/tier0

BUILD_OBJ_DIR=$(BUILD_DIR)/obj

ARCH=i486
# the symbol map file to tell the linker what to export
MAP=module.map

CC?=gcc
CPLUS?=g++
CPP_LIB=-lstdc++

#ARCH_CFLAGS_I486="-mcpu=i586 -mmmx -msse"
# -msse2"
#-malign-loops=4 -malign-jumps=4 -malign-functions=4"

ARCH_CFLAGS_I486="-march=i586 -m32 -mmmx -msse -msse2"
# -msse2 -O3 -pipe -fomit-frame-pointer -ffast-math -fforce-addr -funroll-loops -falign-loops=4 -falign-jumps=4 -falign-functions=4"

ARCH_CFLAGS_I686="-march=i686 -mmmx -msse -msse2 -O3 -pipe -fomit-frame-pointer -ffast-math -fforce-addr -funroll-loops -malign-loops=4 -malign-jumps=4 -malign-functions=4" 
ARCH_CFLAGS_AMD="-march=k6 -mmmx -msse -msse2 -O3 -pipe -fomit-frame-pointer -ffast-math -fforce-addr -funroll-loops -malign-loops=4 -malign-jumps=4 -malign-functions=4"

ifeq ($(ARCH), i486)
	ARCH_CFLAGS=$(ARCH_CFLAGS_I486)
else ifeq ($(ARCH), i686)
	ARCH_CFLAGS=$(ARCH_CFLAGS_I686)
else ifeq ($(ARCH), amd)
	ARCH_CFLAGS=$(ARCH_CFLAGS_AMD)
else
	$(error Specified architecture dosent exist)
endif

# VXP: Control it through the envvar
#LEAKNET_BUILD_CONFIG=-DDEBUG -D_DEBUG
#LEAKNET_BUILD_CONFIG=-DNDEBUG

BASE_CFLAGS="-fpermissive -D_LINUX $(LEAKNET_BUILD_CONFIG) -Dstricmp=strcasecmp -D_strnicmp=strncasecmp -Dstrnicmp=strncasecmp -D_snprintf=snprintf -D_vsnprintf=vsnprintf -D_stricmp=stricmp -D_strcmpi=strcmpi -D_malloca=_alloca"
#BASE_CFLAGS="-rdynamic -fpermissive -D_LINUX -DNDEBUG -Dstricmp=strcasecmp -D_strnicmp=strncasecmp -Dstrnicmp=strncasecmp -D_snprintf=snprintf -D_vsnprintf=vsnprintf -D_stricmp=stricmp -D_strcmpi=strcmpi -D_malloca=_alloca"
#-pipe  -fno-exceptions -fno-rtti
SHLIBEXT=so
SHLIBCFLAGS=-fPIC
SHLIBLDFLAGS="-shared -m32 -Wl,-Map,$@_map.txt"
# -Wl"

#,-Bsymbolic"
#,--version-script=$(MAP)"
ARCMD="ar rvs"
LIBEXT=a

BASE_DEFINES_I486=CC=$(CC) CPLUS=$(CPLUS) CPP_LIB=$(CPP_LIB) BUILD_DIR=$(BUILD_DIR) BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) SOURCE_DIR=$(SOURCE_DIR) ENGINE_SRC_DIR=$(ENGINE_SRC_DIR) COMMON_SRC_DIR=$(COMMON_SRC_DIR) BASE_CFLAGS=$(BASE_CFLAGS) PUBLIC_SRC_DIR=$(PUBLIC_SRC_DIR) DBG_SRC_DIR=$(DBG_SRC_DIR) ARCH_CFLAGS=$(ARCH_CFLAGS_I486) SHLIBLDFLAGS=$(SHLIBLDFLAGS) SHLIBEXT=$(SHLIBEXT) SHLIBCFLAGS=$(SHLIBCFLAGS) LIBEXT=$(LIBEXT) SHLIBLDFLAGS=$(SHLIBLDFLAGS) SHLIBEXT=$(SHLIBEXT) ARCMD=$(ARCMD)


#############################################################################
# PROJECT MAKEFILES
#############################################################################

MAKE_VSTDLIB=$(MAKE) -f Makefile.vstdlib
MAKE_TIER0=$(MAKE) -f Makefile.tier0
MAKE_UNITLIB=$(MAKE) -f Makefile.unitlib
MAKE_VTF=$(MAKE) -f Makefile.vtf
MAKE_IVP_PHYSICS=$(MAKE) -f ivp/Makefile.ivp_physics
MAKE_HK_BASE=$(MAKE) -f ivp/Makefile.hk_base
MAKE_HK_MATH=$(MAKE) -f ivp/Makefile.hk_math
MAKE_IVP_COMPACTBUILDER=$(MAKE) -f ivp/Makefile.ivp_compactbuilder
MAKE_HK_CONSTRAINT=$(MAKE) -f ivp/Makefile.hk_constraints
MAKE_VPHYSICS=$(MAKE) -f Makefile.vphysics
MAKE_STUDIO=$(MAKE) -f Makefile.studiorender
MAKE_MATSYSTEM=$(MAKE) -f Makefile.materialsystem
MAKE_SHADEREMPTY=$(MAKE) -f Makefile.shaderempty
MAKE_FS=$(MAKE) -f Makefile.stdio
MAKE_ENGINE=$(MAKE) -f Makefile.engine
MAKE_CSTRIKE=$(MAKE) -f Makefile.cs_dll
MAKE_HL2=$(MAKE) -f Makefile.hl2_dll
MAKE_DEDICATED=$(MAKE) -f Makefile.dedicated

#############################################################################
# SETUP AND BUILD
#############################################################################

all: build_dir targets

TARGETS=\
	tier0 \
	vstdlib \
	unitlib \
	vtf \
	ivp_physics \
	hk_base \
	hk_math \
	ivp_cb \
	hk_constraints \
	vphysics \
	studiorender \
	materialsystem \
	shaderempty \
	stdio \
	engine \
	cs \
	hl2 \
	dedicated \

build_dir:
	if [ ! -d $(BUILD_DIR) ];then mkdir -p $(BUILD_DIR);fi
	cd $(BUILD_DIR)

targets: $(TARGETS)

vstdlib: tier0
	$(MAKE_VSTDLIB) ARCH=$(ARCH) $(BASE_DEFINES_I486)

tier0:
	$(MAKE_TIER0) ARCH=$(ARCH) $(BASE_DEFINES_I486)

unitlib:
	$(MAKE_UNITLIB) ARCH=$(ARCH) $(BASE_DEFINES_I486)

vtf: tier0 vstdlib
	$(MAKE_VTF) ARCH=$(ARCH) $(BASE_DEFINES_I486)

ivp_physics:
	$(MAKE_IVP_PHYSICS) ARCH=$(ARCH) $(BASE_DEFINES_I486)

hk_base:
	$(MAKE_HK_BASE) ARCH=$(ARCH)  $(BASE_DEFINES_I486)

hk_math:
	$(MAKE_HK_MATH) ARCH=$(ARCH) $(BASE_DEFINES_I486)

ivp_cb:
	$(MAKE_IVP_COMPACTBUILDER) ARCH=$(ARCH)  $(BASE_DEFINES_I486)

hk_constraints:
	$(MAKE_HK_CONSTRAINT) ARCH=$(ARCH)  $(BASE_DEFINES_I486)

vphysics: hk_constraints ivp_cb hk_math hk_base ivp_physics tier0 vstdlib
	$(MAKE_VPHYSICS) ARCH=$(ARCH)  $(BASE_DEFINES_I486)

studiorender: tier0 vstdlib
	$(MAKE_STUDIO) ARCH=$(ARCH) $(BASE_DEFINES_I486)

materialsystem: tier0 vstdlib vtf
	$(MAKE_MATSYSTEM) ARCH=$(ARCH) $(BASE_DEFINES_I486)

shaderempty: materialsystem
	$(MAKE_SHADEREMPTY) ARCH=$(ARCH) $(BASE_DEFINES_I486)

stdio: vstdlib tier0
	$(MAKE_FS) ARCH=$(ARCH) $(BASE_DEFINES_I486)

engine: stdio shaderempty vstdlib tier0
	$(MAKE_ENGINE) ARCH=$(ARCH) $(BASE_DEFINES_I486)

cs: engine
	$(MAKE_CSTRIKE) ARCH=$(ARCH) $(BASE_DEFINES_I486)

hl2: engine
	$(MAKE_HL2) ARCH=$(ARCH) $(BASE_DEFINES_I486)

dedicated: tier0 vstdlib
	$(MAKE_DEDICATED) ARCH=$(ARCH) $(BASE_DEFINES_I486)

clean:
	$(MAKE_TIER0) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_VSTDLIB) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_UNITLIB) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_VTF) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_IVP_PHYSICS) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)   BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_HK_BASE) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_HK_MATH) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_IVP_COMPACTBUILDER) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_HK_CONSTRAINT) ARCH=$(ARCH) LIBEXT=$(LIBEXT)  BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_VPHYSICS) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_STUDIO) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_MATSYSTEM) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_SHADEREMPTY) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_FS) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_ENGINE) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_CSTRIKE) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_HL2) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	$(MAKE_DEDICATED) ARCH=$(ARCH) LIBEXT=$(LIBEXT) BUILD_DIR=$(BUILD_DIR) SHLIBEXT=$(SHLIBEXT)  BUILD_OBJ_DIR=$(BUILD_OBJ_DIR) clean
	-rm -rf $(BUILD_OBJ_DIR)
