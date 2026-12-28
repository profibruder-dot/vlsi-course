library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity full_subtractor is
    port (
        a : in  std_logic;
        b : in  std_logic;
        bin : in  std_logic;
        diff : out std_logic;
        bout : out std_logic
    );
end entity full_subtractor;

architecture rtl of full_subtractor is
begin
    diff <= a xor b xor bin;
    bout <= ((not a) and b) or (bin and (a xnor b));
end architecture rtl;
