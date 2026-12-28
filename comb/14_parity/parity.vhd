library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity parity is
    port (
        d : in  std_logic_vector(7 downto 0);
        even_bit : out std_logic;
        odd_bit : out std_logic
    );
end entity parity;

architecture rtl of parity is
begin
    even_bit <= xor d;
    odd_bit  <= not (xor d);
end architecture rtl;
