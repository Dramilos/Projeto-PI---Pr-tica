library ieee;
use ieee.std_logic_1164.all;
use work.PacotePJ1.all;

entity Somador4Bits is
	port (
	
		a,b: 	in std_logic_vector (3 downto 0);
		cin: in std_logic;
		SUM: out std_logic_vector (3 downto 0);
		cout: out std_logic
		);
				

end entity somador4Bits;

architecture ADD4BITS of somador4Bits is
	signal c: std_logic_vector (3 downto 0);			-- carries usados pra fazer a soma
	begin
		-- BIT 1
		FA0: somadorCompleto
			port map
			(
				a => A(0),
				b => B(0),
				cin => cin,		-- porque o primeiro carry e 0 na soma
				S => SUM(0),   -- vai pro LED
				cout => c(0)      -- vai pro proximo bit
			);
			
		-- BIT 2
		FA1: somadorCompleto
			port map
			(
				a => A(1),
				b => B(1),
				cin => c(0),
				S => SUM(1),   -- vai pro LED
				cout => c(1)      -- vai pro proximo bit
			);
		
		-- BIT 3
		FA2: somadorCompleto
			port map
			(
				a => A(2),
				b => B(2),
				cin => c(1),
				S => SUM(2),   -- vai pro LED
				cout => c(2)      -- vai pro proximo bit
			);
			
		-- BIT 4
		FA3: somadorCompleto
			port map
			(
				a => A(3),
				b => B(3),
				cin => c(2),
				S => SUM(3),   -- vai pro LED
				cout => c(3)      -- vai pro proximo bit
			);
			
		-- mapear o resultado de volta pros sinais
		SUM <= SUM;
		cout <= c(3);
end architecture ADD4BITS;