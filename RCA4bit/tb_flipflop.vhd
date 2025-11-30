library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ff is
end;

architecture behavior_tb_ff of tb_ff is

component flipflop
PORT (D_ff, Clock_ff, Resetn_ff : IN STD_LOGIC;
Q_ff : OUT STD_LOGIC);
END component;

signal d_ff_tb, clock_ff_tb, resetn_ff_tb : std_logic;
signal q_ff_tb : std_logic;

begin

d_ff_tb <= '1';

process
begin
clock_ff_tb <= '0';
wait for 50 ns;
clock_ff_tb <= '1';
wait for 50 ns;
end process;

process
begin
resetn_ff_tb <= '0';
wait for 50 ns;
resetn_ff_tb <= '1';
wait for 50 ns;
end process;

regn_tb : flipflop port map (d_ff_tb, clock_ff_tb, resetn_ff_tb, q_ff_tb);

end behavior_tb_ff;
