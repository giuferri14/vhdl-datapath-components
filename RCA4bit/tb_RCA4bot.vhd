library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_RCA4bit is
end;

architecture behavior_RCA4bit_tb of tb_RCA4bit is

component RCA4bit
port (a_RCA, b_RCA : in signed(3 downto 0);
ci_RCA : in std_logic;
s_RCA : out signed(3 downto 0);
co_RCA : out std_logic);
end component;

signal a_RCA_tb, b_RCA_tb, s_RCA_tb : signed(3 downto 0);
signal ci_RCA_tb, co_RCA_tb : std_logic;

begin

process
begin
a_RCA_tb <= "1001";
b_RCA_tb <= "1001";
ci_RCA_tb <= '0';
wait for 50 ns;
a_RCA_tb <= "1001";
b_RCA_tb <= "0101";
ci_RCA_tb <= '0';
wait for 50 ns;
end process;

RCA4bit_tb : RCA4bit port map (a_RCA_tb, b_RCA_tb, ci_RCA_tb, s_RCA_tb, co_RCA_tb);

end behavior_RCA4bit_tb;
