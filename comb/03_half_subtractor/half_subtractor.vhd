library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity half_subtractor is
    port (
        a : in  std_logic;
        b : in  std_logic;
        diff : out std_logic;
        borrow : out std_logic
    );
end entity half_subtractor;

architecture rtl of half_subtractor is
begin
    diff   <= a xor b;
    borrow <= (not a) and b;
end architecture rtl;
