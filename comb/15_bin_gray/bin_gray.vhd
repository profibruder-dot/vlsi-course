library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin_gray is
    port (
        bin : in  std_logic_vector(3 downto 0);
        gray : out std_logic_vector(3 downto 0);
        back : out std_logic_vector(3 downto 0)
    );
end entity bin_gray;

architecture rtl of bin_gray is
    signal g : std_logic_vector(3 downto 0);
begin
    g <= bin xor ('0' & bin(3 downto 1));
    gray <= g;
    back(3) <= g(3);
    back(2) <= g(3) xor g(2);
    back(1) <= g(3) xor g(2) xor g(1);
    back(0) <= g(3) xor g(2) xor g(1) xor g(0);
end architecture rtl;
