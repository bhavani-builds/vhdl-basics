-- ============================================
-- 4x1 Multiplexer Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Selects 1 of 4 inputs based on 2-bit select line
--              S = "00" -> Y = I0
--              S = "01" -> Y = I1
--              S = "10" -> Y = I2
--              S = "11" -> Y = I3
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_4x1 is
    Port (
        I0 : in  STD_LOGIC;             -- Input 0
        I1 : in  STD_LOGIC;             -- Input 1
        I2 : in  STD_LOGIC;             -- Input 2
        I3 : in  STD_LOGIC;             -- Input 3
        S  : in  STD_LOGIC_VECTOR(1 downto 0);  -- Select lines
        Y  : out STD_LOGIC              -- Output
    );
end mux_4x1;

architecture Behavioral of mux_4x1 is
begin
    process(I0, I1, I2, I3, S)
    begin
        case S is
            when "00"   => Y <= I0;
            when "01"   => Y <= I1;
            when "10"   => Y <= I2;
            when "11"   => Y <= I3;
            when others => Y <= '0';
        end case;
    end process;
end Behavioral;
