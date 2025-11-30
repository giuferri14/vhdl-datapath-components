library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cs64_all is
port (a_all, b_all : in std_logic_vector(3 downto 0);
clock_all, resetn_all : in std_logic;
overflow : out std_logic;
s_all : out std_logic_vector(3 downto 0));
end;

architecture behavior_cs64_all of cs64_all is

component carry_select_adder64bit
Port ( x, y : in STD_LOGIC_VECTOR (63 downto 0);
carry_in : in STD_LOGIC;
sum : out STD_LOGIC_VECTOR (63 downto 0);
carry_out : out STD_LOGIC);
end component;

component flipflop
PORT (D_ff, Clock_ff, Resetn_ff : IN STD_LOGIC;
Q_ff : OUT STD_LOGIC);
END component;

component regn
GENERIC ( N : integer:=4);
PORT (R_regn : IN Std_logic_vector(N-1 DOWNTO 0);
clock_regn, resetn_regn : IN STD_LOGIC;
Q_regn : OUT Std_logic_vector(N-1 DOWNTO 0));
END component;

signal a_sum, b_sum, s_reg : std_logic_vector(3 downto 0);
signal co_overflow : std_logic;
signal ci_all : std_logic;

begin

ci_all <= '0';

reg1 : regn port map (a_all, clock_all, resetn_all, a_sum);
reg2 : regn port map (b_all, clock_all, resetn_all, b_sum);

cs64_sum : carry_select_adder64bit port map (a_sum, b_sum, ci_all, s_reg, co_overflow);
reg_fin : regn port map (s_reg, clock_all, resetn_all, s_all);
flipflop_overflow : flipflop port map (co_overflow, clock_all, resetn_all, overflow);

end behavior_cs64_all;