library ieee;
use ieee.std_logic_1164.all;

entity bm_sequencer is
    port (
        clk     : in  std_logic;
        reset   : in  std_logic;
        start   : in  std_logic;
        load    : out std_logic;
        advance : out std_logic;
        busy    : out std_logic;
        done    : out std_logic
    );
end entity;

architecture rtl of bm_sequencer is
    signal running : std_logic := '0';
    signal completed : std_logic := '0';
    signal step_count : natural range 0 to 4 := 0;
begin
    busy <= running;
    done <= completed;
    load <= start and not running and not reset;
    advance <= running and not reset;

    process(clk, reset)
    begin
        if reset = '1' then
            running <= '0';
            completed <= '0';
            step_count <= 0;
        elsif rising_edge(clk) then
            completed <= '0';
            if running = '0' then
                if start = '1' then
                    running <= '1';
                    step_count <= 0;
                end if;
            elsif step_count = 4 then
                running <= '0';
                completed <= '1';
                step_count <= 0;
            else
                step_count <= step_count + 1;
            end if;
        end if;
    end process;
end architecture;
