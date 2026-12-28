library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder3to8 is
    port (
        a : in  std_logic_vector(2 downto 0);
        en : in  std_logic;
        y : out std_logic_vector(7 downto 0)
    );
end entity decoder3to8;

architecture rtl of decoder3to8 is
begin
    y <= std_logic_vector(shift_left(to_unsigned(1, 8), to_integer(unsigned(a))))
         when en = '1' else (others => '0');
end architecture rtl;
