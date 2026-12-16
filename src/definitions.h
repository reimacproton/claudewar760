//////////////////////////////////////////////////////////////////////
// OpenTibia - an opensource roleplaying game
//////////////////////////////////////////////////////////////////////
// various definitions needed by most files
//////////////////////////////////////////////////////////////////////
// This program is free software; you can redistribute it and/or
// modify it under the terms of the GNU General Public License
// as published by the Free Software Foundation; either version 2
// of the License, or (at your option) any later version.
//
//////////////////////////////////////////////////////////////////////


#ifndef __definitions_h
#define __definitions_h

#ifdef _MSC_VER
#define _CRT_SECURE_NO_WARNINGS
#define _CRT_NONSTDC_NO_WARNINGS
#endif

#ifdef XML_GCC_FREE
#define xmlFreeOTSERV(s)	free(s)
#else
#define xmlFreeOTSERV(s)	xmlFree(s)
#endif

#define BOOST_BIND_GLOBAL_PLACEHOLDERS

#if defined(__WINDOWS__) || defined(WIN32)

#define OTSYS_THREAD_RETURN  void

#define EWOULDBLOCK WSAEWOULDBLOCK

#ifndef WIN64
typedef unsigned int uint32_t;
typedef unsigned short uint16_t;
typedef unsigned char uint8_t;
typedef unsigned long long uint64_t;
#else
typedef uint32_t u_int32_t;
typedef uint16_t u_int16_t;
typedef uint8_t u_int8_t;
typedef uint64_t u_int64_t;
#endif

#pragma warning(disable:4786) // msvc too long debug names in stl

#ifdef MIN
#undef MIN
#endif

#ifdef MAX
#undef MAX
#endif

#ifndef NOMINMAX
#define NOMINMAX
#endif

#include <stdint.h>

#else

#define OTSYS_THREAD_RETURN void*

#include <stdint.h>

#endif


#endif // __definitions_h