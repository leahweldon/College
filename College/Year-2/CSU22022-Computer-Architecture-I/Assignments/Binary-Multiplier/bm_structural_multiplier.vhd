library ieee;
use ieee.std_logic_1164.all;

entity bm_structural_multiplier is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        start     : in  std_logic;
        operand_a : in  std_logic_vector(4 downto 0);
        operand_b : in  std_logic_vector(4 downto 0);
        product   : out std_logic_vector(9 downto 0);
        busy      : out std_logic;
        done      : out std_logic
    );
end entity;

architecture structural of bm_structural_multiplier is
    signal load : std_logic;
    signal advance : std_logic;
begin
    control : entity work.bm_sequencer
        port map (clk => clk, reset => reset, start => start,
                  load => load, advance => advance, busy => busy, done => done);
    datapath : entity work.bm_datapath
        port map (clk => clk, reset => reset, load => load, advance => advance,
                  operand_a => operand_a, operand_b => operand_b, product => product);
end architecture;
