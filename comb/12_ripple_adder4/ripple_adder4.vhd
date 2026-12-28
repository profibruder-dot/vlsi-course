library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ripple_adder4 is
    port (
        a : in  std_logic_vector(3 downto 0);
        b : in  std_logic_vector(3 downto 0);
        cin : in  std_logic;
        sum : out std_logic_vector(3 downto 0);
        cout : out std_logic
    );
end entity ripple_adder4;

architecture rtl of ripple_adder4 is
    signal c : std_logic_vector(4 downto 0);
begin
    c(0) <= cin;
    fa : for i in 0 to 3 generate
        sum(i) <= a(i) xor b(i) xor c(i);
        c(i+1) <= (a(i) and b(i)) or (c(i) and (a(i) xor b(i)));
    end generate;
    cout <= c(4);
end architecture rtl;
