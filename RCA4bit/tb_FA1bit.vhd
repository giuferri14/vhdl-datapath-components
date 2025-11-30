library ieee;
use ieee.std_logic_1164.all;

entity tb_FA1bit is
end;

architecture behavior_tbFA1bit of tb_FA1bit is

component FA1bit
port (ci, a, b : in std_logic;
s, co : out std_logic);
end component;

signal ci_tb, a_tb, b_tb, s_tb, co_tb : std_logic;

begin

process
begin

ci_tb <='0';
a_tb <='0';
b_tb <='0';
wait for 50 ns;

ci_tb <='1';
a_tb <='0';
b_tb <='0';
wait for 50 ns;

ci_tb <='0';
a_tb <='1';
b_tb <='0';
wait for 50 ns;

ci_tb <='1';
a_tb <='1';
b_tb <='0';
wait for 50 ns;

ci_tb <='0';
a_tb <='0';
b_tb <='1';
wait for 50 ns;

ci_tb <='1';
a_tb <='0';
b_tb <='1';
wait for 50 ns;

ci_tb <='0';
a_tb <='1';
b_tb <='1';
wait for 50 ns;

ci_tb <='1';
a_tb <='1';
b_tb <='1';
wait for 50 ns;

end process;

FA1bit_tb : FA1bit port map (ci_tb, a_tb, b_tb, s_tb, co_tb);

end behavior_tbFA1bit;