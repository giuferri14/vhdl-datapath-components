library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RCA4bit is
port (a_RCA, b_RCA : in signed(3 downto 0);
ci_RCA : in std_logic;
s_RCA : out signed(3 downto 0);
co_RCA : out std_logic);
end;

architecture behavior_RCA of RCA4bit is

component FA1bit
port (ci : in std_logic;
a, b : in std_logic;
s : out std_logic;
co : out std_logic);
end component;

signal ci_int : std_logic_vector(2 downto 0);

begin

FA_1 : FA1bit port map (ci_RCA, a_RCA(0), b_RCA(0), s_RCA(0), ci_int(0));

FA_2 : FA1bit port map (ci_int(0), a_RCA(1), b_RCA(1), s_RCA(1), ci_int(1));

FA_3 : FA1bit port map (ci_int(1), a_RCA(2), b_RCA(2), s_RCA(2), ci_int(2));

FA_4 : FA1bit port map (ci_int(2), a_RCA(3), b_RCA(3), s_RCA(3), co_RCA);

end behavior_RCA;
