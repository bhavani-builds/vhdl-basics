-- ============================================
-- 4-bit Up Counter Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Counts from 0 to 15 on rising clock edge
--              Resets to 0 when RST is HIGH
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity counter_4bit is
    Port (
        CLK   : in  STD_LOGIC;           -- Clock input
        RST   : in  STD_LOGIC;           -- Reset (active HIGH)
        COUNT : out STD_LOGIC_VECTOR(3 downto 0)  -- 4-bit output
    );
end counter_4bit;

architecture Behavioral of counter_4bit is
    signal temp : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RST)
    begin
        if RST = '1' then
            temp <= "0000";           -- Reset counter to 0
        elsif rising_edge(CLK) then
            temp <= temp + 1;         -- Increment on clock
        end if;
    end process;

    COUNT <= temp;
end Behavioral;
