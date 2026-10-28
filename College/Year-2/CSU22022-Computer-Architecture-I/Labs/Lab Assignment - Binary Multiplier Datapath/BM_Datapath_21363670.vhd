library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_Datapath_21363670 is
  port (
    clk, reset, start : in std_logic;
    multiplicand, multiplier : in std_logic_vector(4 downto 0);
    product : out std_logic_vector(9 downto 0);
    busy, done : out std_logic
  );
end entity;

architecture rtl of BM_Datapath_21363670 is
  signal m : unsigned(4 downto 0) := (others => '0');
  signal combined : unsigned(10 downto 0) := (others => '0');
  signal count : integer range 0 to 5 := 0;
  signal active : std_logic := '0';
  signal complete : std_logic := '0';
begin
  process(clk, reset)
    variable next_value : unsigned(10 downto 0);
    variable upper : unsigned(5 downto 0);
  begin
    if reset = '1' then
      m <= (others => '0'); combined <= (others => '0');
      count <= 0; active <= '0'; complete <= '0';
    elsif rising_edge(clk) then
      complete <= '0';
      if active = '0' then
        if start = '1' then
          m <= unsigned(multiplicand);
          combined <= "000000" & unsigned(multiplier);
          count <= 0; active <= '1';
        end if;
      else
        next_value := combined;
        if combined(0) = '1' then
          upper := combined(10 downto 5) + resize(m,6);
          next_value(10 downto 5) := upper;
        end if;
        next_value := '0' & next_value(10 downto 1);
        combined <= next_value;
        if count = 4 then
          active <= '0'; complete <= '1'; count <= 5;
        else count <= count + 1; end if;
      end if;
    end if;
  end process;
  product <= std_logic_vector(combined(9 downto 0));
  busy <= active; done <= complete;
end architecture;
