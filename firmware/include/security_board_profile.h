#ifndef SECURITY_BOARD_PROFILE_H
#define SECURITY_BOARD_PROFILE_H
/* Default is the bare ZC702 currently available. Define to 1 only with the
 * custom DAC/PLL hardware and its matching bitstream/constraints attached. */
#ifndef SECURITY_CUSTOM_ANALOG_BOARD
#define SECURITY_CUSTOM_ANALOG_BOARD 0
#endif
/* Enable only after exporting an XSA containing security_trng_axi at this base.
 * The current design_1_wrapper.xsa has NO TRNG; keep this zero for that XSA. */
#ifndef SECURITY_PL_TRNG_PRESENT
#define SECURITY_PL_TRNG_PRESENT 1
#endif
/* Board measurements must establish >= 0.5 bits of min-entropy per raw sample
 * for this exact placed/routed source, sampling period, and operating range.
 * RCT/APT success alone does not authorize this flag. */
#ifndef SECURITY_PL_TRNG_ASSESSED
#define SECURITY_PL_TRNG_ASSESSED 0
#endif
/* Separate lab ELF may use the measured nominal-board source for loopback.
 * This does not mark the operating temperature/voltage range as assessed.
 * Default firmware remains fail-closed while ASSESSED is zero. */
#ifndef SECURITY_NOMINAL_LOOPBACK_TEST
#define SECURITY_NOMINAL_LOOPBACK_TEST 0
#endif
#define SECURITY_TRNG_BASE 0x40050000u
#endif
