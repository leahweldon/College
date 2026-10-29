library ieee;
use ieee.std_logic_1164.all;

entity RippleCarryAdder3Bit_21363670 is
    port (a, b : in std_logic_vector(2 downto 0);
          carry_in : in std_logic;
          sum : out std_logic_vector(2 downto 0);
          carry_out : out std_logic);
end entity;

architecture structural of RippleCarryAdder3Bit_21363670 is
    signal carry : std_logic_vector(3 downto 0);
begin
    carry(0) <= carry_in;
    stage_gen : for i in 0 to 2 generate
        stage : entity work.FullAdder_21363670
            port map(a => a(i), b => b(i), carry_in => carry(i),
                     sum => sum(i), carry_out => carry(i+1));
    end generate;
    carry_out <= carry(3);
end architecture;
