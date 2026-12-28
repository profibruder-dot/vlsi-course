library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparator4 is
    port (
        a : in  std_logic_vector(3 downto 0);
        b : in  std_logic_vector(3 downto 0);
        gt : out std_logic;
        eq : out std_logic;
        lt : out std_logic
    );
end entity comparator4;

architecture rtl of comparator4 is
begin
    gt <= '1' when unsigned(a) > unsigned(b) else '0';
    eq <= '1' when a = b else '0';
    lt <= '1' when unsigned(a) < unsigned(b) else '0';
end architecture rtl;
