library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_regn is
end;

architecture behavior_tb_regn of tb_regn is

component regn
GENERIC ( N : integer:=4);
PORT (R_regn : IN SIGNED(N-1 DOWNTO 0);
clock_regn, resetn_regn : IN STD_LOGIC;
Q_regn : OUT SIGNED(N-1 DOWNTO 0));
END component;

signal clock_tb, resetn_tb : std_logic;
signal r_tb, q_tb : signed(3 downto 0);

begin

r_tb <= "1010";

process
begin
clock_tb <= '0';
wait for 50 ns;
clock_tb <= '1';
wait for 50 ns;
end process;

process
begin
resetn_tb <= '0';
wait for 50 ns;
resetn_tb <= '1';
wait for 50 ns;
end process;

regn_tb : regn port map (r_tb, clock_tb, resetn_tb, q_tb);

end behavior_tb_regn;
