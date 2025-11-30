library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RCA4bit_pins is
port (SW : in std_logic_vector(7 downto 0);
key0, key1 : in std_logic;
ledr : out std_logic_vector(9 downto 0);
hex0, hex1, hex2 : out std_logic_vector(6 downto 0));
end;

architecture behavior_pins of RCA4bit_pins is

function tosigned (arg: std_logic_vector) return signed is
begin
    return signed(arg);
end tosigned;

function to_stdlogic (arg: signed) return std_logic_vector is
begin
    return std_logic_vector(arg);
end to_stdlogic;

component RCA4bit_all
port (a_all, b_all : in signed(3 downto 0);
clock_all, resetn_all : in std_logic;
overflow : out std_logic;
s_all : out signed(3 downto 0));
end component;

signal a_pin, b_pin, s_pin : std_logic_vector(3 downto 0);
signal clock_pin, reset_pin, overflow_pin : std_logic;
signal a_mod, b_mod, s_mod : std_logic_vector(2 downto 0);
signal a_pin_sig, b_pin_sig, s_pin_sig : signed(3 downto 0);

begin

a_pin <= SW(7 downto 4);
b_pin <= SW(3 downto 0);
reset_pin <= key0;
clock_pin <= key1;

a_pin_sig <= tosigned(a_pin);
b_pin_sig <= tosigned(b_pin);

RCA4bit_all_pins : RCA4bit_all port map (a_pin_sig, b_pin_sig, clock_pin, reset_pin, overflow_pin, s_pin_sig);

s_pin <= to_stdlogic(s_pin_sig);

ledr(3 downto 0) <= s_pin;

ledr(9) <= overflow_pin;

a_mod <= a_pin(2 downto 0);
b_mod <= b_pin(2 downto 0);
s_mod <= s_pin(2 downto 0);

with a_mod select
hex0(0) <= '1' when "001",
'1' when "100",
'0' when others;
 
with a_mod select
hex0(1) <= '1' when "101",
'1' when "110",
'0' when others;

with a_mod select
hex0(2) <= '1' when "010",
'0' when others;

with a_mod select
hex0(3) <= '1' when "001",
'1' when "100",
'1' when "111",
'0' when others;

with a_mod select
hex0(4) <= '0' when "000",
'0' when "010",
'0' when "110",
'1' when others;

with a_mod select
hex0(5) <= '1' when "001",
'1' when "010",
'1' when "011",
'0' when others;

with a_mod select
hex0(6) <= '1' when "000",
'1' when "001",
'1' when "111",
'0' when others;


with b_mod select
hex1(0) <= '1' when "001",
'1' when "100",
'0' when others;
 
with b_mod select
hex1(1) <= '1' when "101",
'1' when "110",
'0' when others;

with b_mod select
hex1(2) <= '1' when "010",
'0' when others;

with b_mod select
hex1(3) <= '1' when "001",
'1' when "100",
'1' when "111",
'0' when others;

with b_mod select
hex1(4) <= '0' when "000",
'0' when "010",
'0' when "110",
'1' when others;

with b_mod select
hex1(5) <= '1' when "001",
'1' when "010",
'1' when "011",
'0' when others;

with b_mod select
hex1(6) <= '1' when "000",
'1' when "001",
'1' when "111",
'0' when others;


with s_mod select
hex2(0) <= '1' when "001",
'1' when "100",
'0' when others;
 
with s_mod select
hex2(1) <= '1' when "101",
'1' when "110",
'0' when others;

with s_mod select
hex2(2) <= '1' when "010",
'0' when others;

with s_mod select
hex2(3) <= '1' when "001",
'1' when "100",
'1' when "111",
'0' when others;

with s_mod select
hex2(4) <= '0' when "000",
'0' when "010",
'0' when "110",
'1' when others;

with s_mod select
hex2(5) <= '1' when "001",
'1' when "010",
'1' when "011",
'0' when others;

with s_mod select
hex2(6) <= '1' when "000",
'1' when "001",
'1' when "111",
'0' when others;

end behavior_pins;