library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity demux1to4 is
    port (
        d : in  std_logic;
        sel : in  std_logic_vector(1 downto 0);
        y : out std_logic_vector(3 downto 0)
    );
end entity demux1to4;

architecture rtl of demux1to4 is
begin
    y <= std_logic_vector(shift_left(resize(unsigned'("" & d), 4), to_integer(unsigned(sel))));
end architecture rtl;
