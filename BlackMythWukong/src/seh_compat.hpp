#pragma once

// MSVC structured exception handling is not available in GCC/MinGW.
// These macros keep the guarded call compiling on MinGW: the body still runs,
// but the SEH handler becomes an unreachable `if (false)` block, so a fault
// inside a hook callback is no longer caught and recovered.
//
// The MSVC build is unaffected: both macros expand to the real keywords.

#if defined(__MINGW32__) || defined(__GNUC__)
#define GLOSS_TRY
#define GLOSS_EXCEPT(filter) if (false)
#else
#define GLOSS_TRY __try
#define GLOSS_EXCEPT(filter) __except (filter)
#endif
