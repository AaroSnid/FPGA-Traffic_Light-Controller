library ieee;
use ieee.std_logic_1164.all;


entity holding_register is port (

			clk					: in std_logic;
			reset				: in std_logic;
			register_clr		: in std_logic;
			din					: in std_logic;
			dout				: out std_logic
  );
 end holding_register;
 
 architecture circuit of holding_register is

	Signal sreg				: std_logic;


BEGIN


Process(clk)
begin
	If(rising_edge(clk)) then
		IF(reset = '0') THEN
			sreg <= (din OR sreg) AND NOT(reset OR register_clr);
		ELSE
			sreg <= '0';
		End IF;
	end if;
	
end process;

	dout <= sreg;

end;