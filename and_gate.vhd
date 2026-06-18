-- ============================================
-- AND Gate Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Basic 2-input AND gate
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and_gate is
    Port (
        A : in  STD_LOGIC;   -- Input A
        B : in  STD_LOGIC;   -- Input B
        Y : out STD_LOGIC    -- Output Y = A AND B
    );
end and_gate;

architecture Behavioral of and_gate is
begin
    Y <= A AND B;
end Behavioral;
