LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY regn IS
GENERIC ( N : integer:=4);
PORT (R_regn : IN SIGNED(N-1 DOWNTO 0);
clock_regn, resetn_regn : IN STD_LOGIC;
Q_regn : OUT SIGNED(N-1 DOWNTO 0));
END regn;

ARCHITECTURE behavior_regn OF regn IS

BEGIN

PROCESS (Clock_regn, Resetn_regn)
BEGIN
IF (Resetn_regn = '0') THEN -- quando il reset è attivo 
Q_regn <= (OTHERS => '0'); -- vengono assegnati a zero tutti i bit del segnale q
ELSIF (Clock_regn'EVENT AND Clock_regn = '1') THEN -- quando il clock inizia a cambiare (event) e ha valore uno allora
Q_regn <= R_regn; -- il registro passa in uscita il valore in ingresso
END IF;
END PROCESS;

END behavior_regn;