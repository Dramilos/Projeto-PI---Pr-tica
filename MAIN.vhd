library ieee;
use ieee.std_logic_1164.all;
use work.PacotePJ1.all;

-- a funçao desse arquivo e conectar todos os codigos e traduzir os botoes fisicos em variaveis

entity PJ1 is
	port (
			SW: in std_logic_vector (10 downto 0);		-- 11 switches (0 ao 10)
			LEDR: out std_logic_vector (5 downto 0);	-- 6 leds vermelhos
			HEX: out std_logic_vector (6 downto 0)		-- displays HEX
			);
end PJ1;

architecture SOMAR of PJ1 is
	-- sinais internos da placa pros carries
	signal A, B, SUM: std_logic_vector (3 downto 0);
	signal OPCODE: std_logic_vector (2 downto 0);
	signal CarryIn: std_logic;
	
	begin
		-- mapear as entradas fisicas da placa pra variaveis digitais
		A <= SW(10 downto 7);			-- A e B correspondem aos bits que iremos realizar as operaçoes
		B <= SW(6 downto 3);
		OPCODE <= SW(2 downto 0);
		
		CarryIn <= '0';
		
		SOMA: entity work.somador4bits
			port map (
				A => A,
				B => B,
				SUM => SUM,
				cin => CarryIn
			);
			
		LEDR(3 downto 0) <= SUM;
			
end architecture SOMAR;