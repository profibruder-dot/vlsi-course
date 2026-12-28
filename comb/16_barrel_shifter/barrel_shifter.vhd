library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity barrel_shifter is
    port (
        d : in  std_logic_vector(7 downto 0);
        amt : in  std_logic_vector(2 downto 0);
        y : out std_logic_vector(7 downto 0)
    );
end entity barrel_shifter;

architecture rtl of barrel_shifter is
    signal s1, s2 : std_logic_vector(7 downto 0);
begin
    s1 <= d(6 downto 0) & '0'   when amt(0) = '1' else d;
    s2 <= s1(5 downto 0) & "00" when amt(1) = '1' else s1;
    y  <= s2(3 downto 0) & "0000" when amt(2) = '1' else s2;
end architecture rtl;
