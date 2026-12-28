library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_adder is
    port (
        a : in  std_logic_vector(3 downto 0);
        b : in  std_logic_vector(3 downto 0);
        cin : in  std_logic;
        sum : out std_logic_vector(3 downto 0);
        cout : out std_logic
    );
end entity bcd_adder;

architecture rtl of bcd_adder is
    signal t, adj : unsigned(4 downto 0);
begin
    t    <= resize(unsigned(a), 5) + unsigned(b) + unsigned'("" & cin);
    adj  <= t + 6 when t > 9 else t;
    sum  <= std_logic_vector(adj(3 downto 0));
    cout <= '1' when t > 9 else '0';
end architecture rtl;
