library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity priority_encoder is
    port (
        d : in  std_logic_vector(7 downto 0);
        y : out std_logic_vector(2 downto 0);
        valid : out std_logic
    );
end entity priority_encoder;

architecture rtl of priority_encoder is
begin
    y <= "111" when d(7) = '1' else "110" when d(6) = '1' else
         "101" when d(5) = '1' else "100" when d(4) = '1' else
         "011" when d(3) = '1' else "010" when d(2) = '1' else
         "001" when d(1) = '1' else "000";
    valid <= '0' when d = x"00" else '1';
end architecture rtl;
