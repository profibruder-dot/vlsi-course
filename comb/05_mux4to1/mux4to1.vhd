library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux4to1 is
    port (
        d : in  std_logic_vector(3 downto 0);
        sel : in  std_logic_vector(1 downto 0);
        y : out std_logic
    );
end entity mux4to1;

architecture rtl of mux4to1 is
begin
    y <= d(to_integer(unsigned(sel)));
end architecture rtl;
