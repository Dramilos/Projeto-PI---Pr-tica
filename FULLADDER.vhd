library ieee;
use ieee.std_logic_1164.all;

-- arquivo com a logica do somador

entity somadorCompleto is
	port (

		a,b,cin: in std_logic;
		S,cout: out std_logic
		);
	
end entity somadorCompleto;

architecture Logica of somadorCompleto is
begin

	S <= (a XOR b XOR cin);
	cout <= ((a AND b) or (a AND cin) or (b AND cin));

end architecture Logica;