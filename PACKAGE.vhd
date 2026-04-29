library ieee;
use ieee.std_logic_1164.all;

package PacotePJ1 is
	component somadorCompleto is
		port (
				a,b, cin: 	in std_logic;
				S, cout: out std_logic
				);
	end component;
	
	component somador4Bits is
		port (
				a,b, cin: 	in std_logic;
				S, cout: out std_logic
				);
	end component;
end package PacotePJ1;