library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_b64rca is
end;

architecture behavior_RCA4bit_tb of tb_b64rca is

component RCA64
GENERIC(n: INTEGER := 2);
port (
cin : in std_logic;
x, y : in std_logic_vector(63 downto 0);
sum : out std_logic_vector(63 downto 0);
cout : out std_logic);
end component;

signal cin_tb : std_logic;
signal x_tb, y_tb, sum_tb : std_logic_vector(63 downto 0);
signal cout_tb : std_logic;

begin

process
begin
cin_tb <= '0';
x_tb(3 downto 0) <= "1010";
x_tb ( 63 downto 4) <= (others =>  '0');
y_tb(3 downto 0) <= "1111";
y_tb( 63 downto 4) <= (others =>  '0');
wait for 50 ns;

cin_tb <= '0';
x_tb(3 downto 0) <= "1000";
x_tb ( 63 downto 4) <= (others =>  '0');
y_tb(3 downto 0) <= "1011";
y_tb( 63 downto 4) <= (others =>  '1');
wait for 50 ns;

end process;

RCA64_tb : RCA64 port map (cin_tb, x_tb, y_tb, sum_tb, cout_tb);

end behavior_RCA4bit_tb;

