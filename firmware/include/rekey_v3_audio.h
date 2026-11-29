#ifndef REKEY_V3_AUDIO_H
#define REKEY_V3_AUDIO_H
#include "rekey_v3_hw.h"
/* Fresh PL codec/FIR required. A second invocation is refused until PL reload. */
int rv3_audio_run(rv3_hw *hw,int with_rekey);
/* Digital IF only: 10–30 MHz / 64 channels, shared by finite SD and RAM replay. */
void rv3_audio_configure_if(uint32_t period);
#endif
