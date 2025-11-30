library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FA1bit is
port (ci : in std_logic;
a, b : in std_logic;
s : out std_logic;
co : out std_logic);
end;

architecture behavior_FA1bit of FA1bit is

component multiplexer2to1
PORT (s_in : IN std_logic;
x, y : IN std_logic;
mux_out : OUT std_logic);
END component;

signal sel : std_logic;

begin

s <= (a xor b) xor (ci);
sel <= a xor b;

assegnazione_co : multiplexer2to1 port map (sel, b, ci, co);

end behavior_FA1bit;