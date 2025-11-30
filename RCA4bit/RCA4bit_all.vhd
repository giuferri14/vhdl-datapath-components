library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RCA4bit_all is
port (a_all, b_all : in signed(3 downto 0);
clock_all, resetn_all : in std_logic;
overflow : out std_logic;
s_all : out signed(3 downto 0));
end;

architecture behavior_RCA4bit_all of RCA4bit_all is

component regn
GENERIC ( N : integer:=4);
PORT (R_regn : IN SIGNED(N-1 DOWNTO 0);
clock_regn, resetn_regn : IN STD_LOGIC;
Q_regn : OUT SIGNED(N-1 DOWNTO 0));
END component;

component flipflop
PORT (D_ff, Clock_ff, Resetn_ff : IN STD_LOGIC;
Q_ff : OUT STD_LOGIC);
END component;

component RCA4bit
port (a_RCA, b_RCA : in signed(3 downto 0);
ci_RCA : in std_logic;
s_RCA : out signed(3 downto 0);
co_RCA : out std_logic);
end component;

signal a_sum, b_sum, s_reg : signed(3 downto 0);
signal co_overflow : std_logic;
signal ci_all : std_logic;

begin

ci_all <= '0';

reg1 : regn port map (a_all, clock_all, resetn_all, a_sum);
reg2 : regn port map (b_all, clock_all, resetn_all, b_sum);

RCA4bit_sum : RCA4bit port map (a_sum, b_sum, ci_all, s_reg, co_overflow);
reg_fin : regn port map (s_reg, clock_all, resetn_all, s_all);
flipflop_overflow : flipflop port map (co_overflow, clock_all, resetn_all, overflow);

end behavior_RCA4bit_all;

