-- Adapter around BSD-3-Clause neoTRNG_cell (see third_party/neoTRNG).
-- Uses RAW synchronized XOR samples: no von Neumann filter or CRC whitening.
library ieee;
use ieee.std_logic_1164.all;
entity security_trng_raw is
  generic (SIM_MODE : boolean := false);
  port (clk_i, rstn_i, enable_i : in std_logic;
        bit_o, ready_o : out std_logic);
end entity;
architecture rtl of security_trng_raw is
  signal cell_en, cell_rnd : std_logic_vector(7 downto 0);
  signal en_in : std_logic_vector(7 downto 0);
begin
  en_in <= cell_en(6 downto 0) & enable_i;
  cells: for i in 0 to 7 generate
    source_cell: entity work.neoTRNG_cell
      generic map (NUM_INV => 5 + 2*i, SIM_MODE => SIM_MODE)
      port map (clk_i => clk_i, rstn_i => rstn_i,
                en_i => en_in(i), en_o => cell_en(i), rnd_o => cell_rnd(i));
  end generate;
  process(cell_rnd)
    variable b : std_logic;
  begin
    b := '0';
    for i in 0 to 7 loop b := b xor cell_rnd(i); end loop;
    bit_o <= b;
  end process;
  ready_o <= cell_en(7);
end architecture;
