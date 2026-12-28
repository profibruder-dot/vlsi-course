library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu4 is
    port (
        a : in  std_logic_vector(3 downto 0);
        b : in  std_logic_vector(3 downto 0);
        op : in  std_logic_vector(2 downto 0);
        y : out std_logic_vector(3 downto 0);
        carry : out std_logic;
        zero : out std_logic
    );
end entity alu4;

architecture rtl of alu4 is
    signal r : unsigned(4 downto 0);
begin
    -- op: 0 add, 1 sub, 2 and, 3 or, 4 xor, 5 not, 6 shl, 7 shr
    with op select r <=
        resize(unsigned(a), 5) + unsigned(b) when "000",
        resize(unsigned(a), 5) - unsigned(b) when "001",
        unsigned('0' & (a and b))            when "010",
        unsigned('0' & (a or b))             when "011",
        unsigned('0' & (a xor b))            when "100",
        unsigned('0' & (not a))              when "101",
        unsigned('0' & a(2 downto 0) & '0')  when "110",
        unsigned("00" & a(3 downto 1))       when others;
    y     <= std_logic_vector(r(3 downto 0));
    carry <= r(4);
    zero  <= '1' when r(3 downto 0) = 0 else '0';
end architecture rtl;
