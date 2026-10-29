library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_ControlMemory_21363670_TB is end entity;
architecture test of CPU_ControlMemory_21363670_TB is
  signal Address, NA : std_logic_vector(16 downto 0) := (others => '0');
  signal MS : std_logic_vector(2 downto 0);
  signal MC, IL, PI, PL, MB, MD, RW, MM, MW, RV, RC, RN, RZ, FL : std_logic;
  signal TD, TA, TB : std_logic_vector(3 downto 0);
  signal FS : std_logic_vector(4 downto 0);
begin
  dut : entity work.CPU_ControlMemory_21363670
    port map(Address=>Address, NA=>NA, MS=>MS, MC=>MC, IL=>IL, PI=>PI, PL=>PL,
      TD=>TD, TA=>TA, TB=>TB, MB=>MB, FS=>FS, MD=>MD, RW=>RW, MM=>MM, MW=>MW,
      RV=>RV, RC=>RC, RN=>RN, RZ=>RZ, FL=>FL);
  process
  begin
    Address <= std_logic_vector(to_unsigned(0,17)); wait for 10 ns;
    assert IL='1' and PI='1' and unsigned(NA)=1 report "fetch control word" severity failure;
    Address <= std_logic_vector(to_unsigned(1,17)); wait for 10 ns;
    assert MS="001" and unsigned(NA)=2 report "dispatch control word" severity failure;
    Address <= std_logic_vector(to_unsigned(2,17)); wait for 10 ns;
    assert RW='1' and FL='1' and unsigned(NA)=0 report "ALU control word" severity failure;
    Address <= std_logic_vector(to_unsigned(3,17)); wait for 10 ns;
    assert RW='1' and MD='1' report "load control word" severity failure;
    Address <= std_logic_vector(to_unsigned(4,17)); wait for 10 ns;
    assert MW='1' and RW='0' report "store control word" severity failure;
    Address <= std_logic_vector(to_unsigned(5,17)); wait for 10 ns;
    assert PL='1' and unsigned(NA)=0 report "branch control word" severity failure;
    Address <= std_logic_vector(to_unsigned(16,17)); wait for 10 ns;
    assert NA=(16 downto 0 => '0') and IL='0' and PI='0' and MW='0' and RW='0'
      report "out-of-range control address should be idle" severity failure;
    Address <= std_logic_vector(to_unsigned(131071,17)); wait for 10 ns;
    assert NA=(16 downto 0 => '0') and FL='0' report "highest address should be idle" severity failure;
    report "Control memory tests completed" severity note;
    wait;
  end process;
end architecture;
