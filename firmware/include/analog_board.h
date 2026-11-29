#ifndef ANALOG_BOARD_H
#define ANALOG_BOARD_H

/* Apply the confirmed legacy board's SPI setup and five-word PS1 LO profile.
 * Does not write DAC configuration or PS0 PLL registers, or verify PLL lock.
 * One attempt per boot. Any error prevents the analog application from running. */
int analog_board_init(void);

#endif
