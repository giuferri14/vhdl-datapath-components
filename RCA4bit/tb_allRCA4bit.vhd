library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_allRCA4bit is
end;

architecture behavior_tb_allRCA4bit of tb_allRCA4bit is

component RCA4bit_all
port (a_all, b_all : in signed(3 downto 0);
clock_all, resetn_all : in std_logic;
overflow : out std_logic;
s_all : out signed(3 downto 0));
end component;

signal a_all_tb, b_all_tb, s_all_tb : signed(3 downto 0);
signal ci_all_tb, clock_all_tb, resetn_all_tb, overflow_tb : std_logic;

begin

a_all_tb <= "0001";
b_all_tb <= "0001";
ci_all_tb <= '0';

process
begin
clock_all_tb <= '0';
wait for 5 ns;
clock_all_tb <= '1';
wait for 5 ns;
end process;

process
begin
resetn_all_tb <= '0';
wait for 10 ns;
resetn_all_tb <= '1';
wait for 10 ns;
end process;

RCA4bit_all_tb : RCA4bit_all port map (a_all_tb, b_all_tb, clock_all_tb, resetn_all_tb, overflow_tb, s_all_tb);

end behavior_tb_allRCA4bit;