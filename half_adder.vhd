-- ============================================
-- Half Adder Implementation in VHDL
-- Author  : N. Naga Durga Bhavani
-- Description: Adds two 1-bit numbers
--              Sum  = A XOR B
--              Carry = A AND B
-- ============================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder is
    Port (
        A     : in  STD_LOGIC;   -- Input A
        B     : in  STD_LOGIC;   -- Input B
        SUM   : out STD_LOGIC;   -- Sum output
        CARRY : out STD_LOGIC    -- Carry output
    );
end half_adder;

architecture Behavioral of half_adder is
begin
    SUM   <= A XOR B;
    CARRY <= A AND B;
end Behavioral;
