library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_RippleCarryAdder5Bit_21363670 is
  port (
    a, b : in std_logic_vector(4 downto 0);
    cin : in std_logic;
    sum : out std_logic_vector(4 downto 0);
    cout : out std_logic
  );
end entity;

architecture rtl of BM_RippleCarryAdder5Bit_21363670 is
  signal carry : std_logic_vector(5 downto 0);
begin
  carry(0) <= cin;
  stages : for i in 0 to 4 generate
    fa : entity work.BM_FullAdder_21363670
      port map(a=>a(i),b=>b(i),cin=>carry(i),sum=>sum(i),cout=>carry(i+1));
  end generate;
  cout <= carry(5);
end architecture;
