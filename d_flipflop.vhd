-- ============================================
-- D Flip-Flop Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Basic D Flip-Flop with synchronous reset
--              Q captures D value on rising clock edge
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_flipflop is
    Port (
        CLK : in  STD_LOGIC;   -- Clock input
        RST : in  STD_LOGIC;   -- Synchronous Reset
        D   : in  STD_LOGIC;   -- Data input
        Q   : out STD_LOGIC    -- Output
    );
end d_flipflop;

architecture Behavioral of d_flipflop is
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            if RST = '1' then
                Q <= '0';      -- Reset output to 0
            else
                Q <= D;        -- Capture D on clock edge
            end if;
        end if;
    end process;
end Behavioral;
