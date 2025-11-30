library ieee;
use ieee.std_logic_1164.all;

entity tb_cs64 is
end;

architecture behavior_tbcs64 of tb_cs64 is

component carry_select_adder64bit
Port ( x, y : in STD_LOGIC_VECTOR (63 downto 0);
carry_in : in STD_LOGIC;
sum : out STD_LOGIC_VECTOR (63 downto 0);
carry_out : out STD_LOGIC);
end component;

signal x_tb, y_tb, sum_tb : std_logic_vector(63 downto 0);
signal carryin_tb, carryout_tb : std_logic;

begin

process
begin
carryin_tb <= '0';
x_tb(3 downto 0) <= "1010";
x_tb ( 63 downto 4) <= (others =>  '0');
y_tb(3 downto 0) <= "1111";
y_tb( 63 downto 4) <= (others =>  '0');
wait for 50 ns;

carryin_tb <= '1';
x_tb(3 downto 0) <= "1000";
x_tb ( 63 downto 4) <= (others =>  '0');
y_tb(3 downto 0) <= "1011";
y_tb( 63 downto 4) <= (others =>  '1');
wait for 50 ns;

end process;

carryselect_tb : carry_select_adder64bit port map (x_tb, y_tb, carryin_tb, sum_tb, carryout_tb);

end behavior_tbcs64;
