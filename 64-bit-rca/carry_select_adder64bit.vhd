library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity carry_select_adder64bit is
Port ( x, y : in STD_LOGIC_VECTOR (63 downto 0);
carry_in : in STD_LOGIC;
sum : out STD_LOGIC_VECTOR (63 downto 0);
carry_out : out STD_LOGIC);
end carry_select_adder64bit;
 
architecture behavioral of carry_select_adder64bit is
 
component FA1bit
port (ci : in std_logic;
a, b : in std_logic;
s : out std_logic;
co : out std_logic);
end component;
 
component multiplexer2to1 is
PORT (s_in : IN std_logic;
x, y : IN std_logic;
mux_out : OUT std_logic);
END component;
 
signal A, B, C0, C1: STD_LOGIC_VECTOR(63 DOWNTO 0);

begin

gen: for i in 0 to 63 generate
fa1to63_0: FA1bit port map ('0', x(i), y(i), A(i), C0(i));
fa1to63_1: FA1bit port map ('1', x(i), y(i), B(i), C1(i));
mux_iterate : multiplexer2to1 port map (carry_in, A(i), B(i), sum(i));
end generate;

mux_finale : multiplexer2to1 port map (carry_in, c0(63), c1(63), carry_out);

end behavioral;