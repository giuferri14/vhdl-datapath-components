library IEEE;
use IEEE.std_logic_1164.all;

entity RCA64 is
port ( cin : in std_logic;
    x, y : in std_logic_vector(63 downto 0);
    sum : out std_logic_vector(63 downto 0);
    cout : out std_logic );
end entity;

architecture behavioral of RCA64 is

component FA1bit is
port (ci : in std_logic;
a, b : in std_logic;
s : out std_logic;
co : out std_logic);
end component;

SIGNAL t: std_logic_vector(64 downto 0);

BEGIN

t(0) <= Cin; 
 
FA: for i in 0 to 63 generate
FA_i: FA1bit PORT MAP (t(i), x(i), y(i), sum(i), t(i+1));
end generate;

Cout <= t(64);

end behavioral;