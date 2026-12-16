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

#include <cstdio>
#include <cstdint>
#include <cstdlib>

#ifdef _MSC_VER
#define _CRT_SECURE_NO_WARNINGS
#define _CRT_NONSTDC_NO_WARNINGS
#endif

#ifdef XML_GCC_FREE
#define xmlFreeOTSERV(s)	free(s)
#else
#define xmlFreeOTSERV(s)	xmlFree(const_cast<void*>(static_cast<const void*>(s)))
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
typedef int64_t __int64;

#ifndef _MSC_VER
inline char* itoa(int value, char* buffer, int radix)
{
    char* start = buffer;
    unsigned int number = (radix == 10 && value < 0)
        ? static_cast<unsigned int>(-(value + 1)) + 1U
        : static_cast<unsigned int>(value);
    if(radix == 10 && value < 0)
        *buffer++ = '-';
    char* digits = buffer;
    do {
        unsigned int digit = number % static_cast<unsigned int>(radix);
        *buffer++ = static_cast<char>((digit < 10) ? ('0' + digit) : ('a' + digit - 10));
        number /= static_cast<unsigned int>(radix);
    } while(number != 0);
    *buffer = '\0';
    for(char *left = digits, *right = buffer - 1; left < right; ++left, --right) {
        char tmp = *left;
        *left = *right;
        *right = tmp;
    }
    (void)start;
    return start;
}

inline char* ltoa(long value, char* buffer, int radix)
{
    char* start = buffer;
    unsigned long number = (radix == 10 && value < 0)
        ? static_cast<unsigned long>(-(value + 1)) + 1UL
        : static_cast<unsigned long>(value);
    if(radix == 10 && value < 0)
        *buffer++ = '-';
    char* digits = buffer;
    do {
        unsigned long digit = number % static_cast<unsigned long>(radix);
        *buffer++ = static_cast<char>((digit < 10) ? ('0' + digit) : ('a' + digit - 10));
        number /= static_cast<unsigned long>(radix);
    } while(number != 0);
    *buffer = '\0';
    for(char *left = digits, *right = buffer - 1; left < right; ++left, --right) {
        char tmp = *left;
        *left = *right;
        *right = tmp;
    }
    return start;
}

inline char* _i64toa(__int64 value, char* buffer, int radix)
{
    char* start = buffer;
    uint64_t number = (radix == 10 && value < 0)
        ? static_cast<uint64_t>(-(value + 1)) + 1ULL
        : static_cast<uint64_t>(value);
    if(radix == 10 && value < 0)
        *buffer++ = '-';
    char* digits = buffer;
    do {
        uint64_t digit = number % static_cast<uint64_t>(radix);
        *buffer++ = static_cast<char>((digit < 10) ? ('0' + digit) : ('a' + digit - 10));
        number /= static_cast<uint64_t>(radix);
    } while(number != 0);
    *buffer = '\0';
    for(char *left = digits, *right = buffer - 1; left < right; ++left, --right) {
        char tmp = *left;
        *left = *right;
        *right = tmp;
    }
    return start;
}

inline __int64 _atoi64(const char* value)
{
    return static_cast<__int64>(std::strtoll(value, nullptr, 10));
}
#endif

#endif


#endif // __definitions_h