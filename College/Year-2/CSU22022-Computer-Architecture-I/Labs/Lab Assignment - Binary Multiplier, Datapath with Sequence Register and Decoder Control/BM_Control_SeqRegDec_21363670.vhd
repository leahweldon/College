library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_Control_SeqRegDec_21363670 is
  port (
    clk, reset, start : in std_logic;
    step_enable, done : out std_logic
  );
end entity;

architecture rtl of BM_Control_SeqRegDec_21363670 is
  signal count : integer range 0 to 5 := 0;
  signal active : std_logic := '0';
  signal pulse : std_logic := '0';
begin
  process(clk,reset) begin
    if reset = '1' then count <= 0; active <= '0'; pulse <= '0';
    elsif rising_edge(clk) then
      pulse <= '0';
      if active = '0' then
        if start = '1' then count <= 0; active <= '1'; end if;
      elsif count = 4 then
        count <= 5; active <= '0'; pulse <= '1';
      else count <= count + 1; end if;
    end if;
  end process;
  step_enable <= active; done <= pulse;
end architecture;
