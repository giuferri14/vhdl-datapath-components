LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY flipflop IS
PORT (D_ff, Clock_ff, Resetn_ff : IN STD_LOGIC;
Q_ff : OUT STD_LOGIC);
END flipflop;

ARCHITECTURE Behavior_ff OF flipflop IS

BEGIN

PROCESS (Clock_ff, Resetn_ff)
BEGIN
IF (Resetn_ff = '0') THEN -- asynchronous clear 
Q_ff <= '0';
ELSIF (Clock_ff'EVENT AND Clock_ff = '1') THEN -- quando il clock si attiva ed ha valore zero
Q_ff <= D_ff; -- salvo il valore
END IF;

END PROCESS;

END Behavior_ff;
