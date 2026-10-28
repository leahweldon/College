library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_ControlMemory_21363670_StudentSequence_TB is
end entity;

architecture test of CPU_ControlMemory_21363670_StudentSequence_TB is
 signal address : std_logic_vector(16 downto 0) := (others => '0');
 signal na : std_logic_vector(16 downto 0);
 signal fs : std_logic_vector(4 downto 0);
begin
 uut: entity work.CPU_ControlMemory_21363670
 port map (Address=>address, NA=>na, FS=>fs, MS=>open, MC=>open, IL=>open, PI=>open, PL=>open, TD=>open, TA=>open, TB=>open, MB=>open, MD=>open, RW=>open, MM=>open, MW=>open, RV=>open, RC=>open, RN=>open, RZ=>open, FL=>open);
 process
 begin
  address <= std_logic_vector(to_unsigned(70, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(0, 5)) report "FS mismatch at 70: A" severity failure;
  assert na = std_logic_vector(to_unsigned(71, 17)) report "NA mismatch at 70" severity failure;
  address <= std_logic_vector(to_unsigned(71, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(24, 5)) report "FS mismatch at 71: SLB" severity failure;
  assert na = std_logic_vector(to_unsigned(72, 17)) report "NA mismatch at 71" severity failure;
  address <= std_logic_vector(to_unsigned(72, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(1, 5)) report "FS mismatch at 72: INC" severity failure;
  assert na = std_logic_vector(to_unsigned(73, 17)) report "NA mismatch at 72" severity failure;
  address <= std_logic_vector(to_unsigned(73, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(8, 5)) report "FS mismatch at 73: AND" severity failure;
  assert na = std_logic_vector(to_unsigned(74, 17)) report "NA mismatch at 73" severity failure;
  address <= std_logic_vector(to_unsigned(74, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(2, 5)) report "FS mismatch at 74: ADD" severity failure;
  assert na = std_logic_vector(to_unsigned(75, 17)) report "NA mismatch at 74" severity failure;
  address <= std_logic_vector(to_unsigned(75, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(16, 5)) report "FS mismatch at 75: B" severity failure;
  assert na = std_logic_vector(to_unsigned(76, 17)) report "NA mismatch at 75" severity failure;
  address <= std_logic_vector(to_unsigned(76, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(3, 5)) report "FS mismatch at 76: ADDC" severity failure;
  assert na = std_logic_vector(to_unsigned(77, 17)) report "NA mismatch at 76" severity failure;
  address <= std_logic_vector(to_unsigned(77, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(20, 5)) report "FS mismatch at 77: SRB" severity failure;
  assert na = std_logic_vector(to_unsigned(78, 17)) report "NA mismatch at 77" severity failure;
  address <= std_logic_vector(to_unsigned(78, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(4, 5)) report "FS mismatch at 78: A_NOT_B" severity failure;
  assert na = std_logic_vector(to_unsigned(79, 17)) report "NA mismatch at 78" severity failure;
  address <= std_logic_vector(to_unsigned(79, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(14, 5)) report "FS mismatch at 79: NOT_A" severity failure;
  assert na = std_logic_vector(to_unsigned(80, 17)) report "NA mismatch at 79" severity failure;
  address <= std_logic_vector(to_unsigned(80, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(7, 5)) report "FS mismatch at 80: A_ALT" severity failure;
  assert na = std_logic_vector(to_unsigned(81, 17)) report "NA mismatch at 80" severity failure;
  address <= std_logic_vector(to_unsigned(81, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(10, 5)) report "FS mismatch at 81: OR" severity failure;
  assert na = std_logic_vector(to_unsigned(82, 17)) report "NA mismatch at 81" severity failure;
  address <= std_logic_vector(to_unsigned(82, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(6, 5)) report "FS mismatch at 82: DEC" severity failure;
  assert na = std_logic_vector(to_unsigned(83, 17)) report "NA mismatch at 82" severity failure;
  address <= std_logic_vector(to_unsigned(83, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(5, 5)) report "FS mismatch at 83: SUB" severity failure;
  assert na = std_logic_vector(to_unsigned(84, 17)) report "NA mismatch at 83" severity failure;
  address <= std_logic_vector(to_unsigned(84, 17));
  wait for 1 ns;
  assert fs = std_logic_vector(to_unsigned(12, 5)) report "FS mismatch at 84: XOR" severity failure;
  assert na = std_logic_vector(to_unsigned(70, 17)) report "NA mismatch at 84" severity failure;
  report "Student control sequence completed" severity note;
  wait;
 end process;
end architecture;
