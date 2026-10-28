library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_SeqRegDec_Multipier_21363670 is
  port (
    clk, reset, start : in std_logic;
    multiplicand, multiplier : in std_logic_vector(4 downto 0);
    product : out std_logic_vector(9 downto 0);
    busy, done : out std_logic
  );
end entity;

architecture rtl of BM_SeqRegDec_Multipier_21363670 is
begin
  unit : entity work.BM_Datapath_21363670
    port map(clk=>clk,reset=>reset,start=>start,multiplicand=>multiplicand,
             multiplier=>multiplier,product=>product,busy=>busy,done=>done);
end architecture;
