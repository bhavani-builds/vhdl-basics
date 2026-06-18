-- ============================================
-- Full Adder Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Adds three 1-bit numbers (A, B, Cin)
--              Sum  = A XOR B XOR Cin
--              Cout = (A AND B) OR (Cin AND (A XOR B))
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    Port (
        A    : in  STD_LOGIC;   -- Input A
        B    : in  STD_LOGIC;   -- Input B
        CIN  : in  STD_LOGIC;   -- Carry In
        SUM  : out STD_LOGIC;   -- Sum output
        COUT : out STD_LOGIC    -- Carry Out
    );
end full_adder;

architecture Behavioral of full_adder is
begin
    SUM  <= A XOR B XOR CIN;
    COUT <= (A AND B) OR (CIN AND (A XOR B));
end Behavioral;
