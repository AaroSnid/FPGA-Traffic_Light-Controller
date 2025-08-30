library ieee;
use ieee.std_logic_1164.all;


Entity synchronizer IS PORT (

			clk_in		: in std_logic;
			reset			: in std_logic;
			synch_in		: in std_logic;
			synch_out	: out std_logic
  );
END synchronizer;
 
 
Architecture Sreg OF synchronizer IS

	Signal 	Sreg	: std_logic_vector(1 downto 0);

BEGIN

Process(clk_in) 
	
BEGIN 
	
	IF(rising_edge(clk_in)) THEN
		Sreg(0) <= synch_in AND NOT reset;
		Sreg(1) <= Sreg(0) AND NOT reset;
		
	END IF;
	 
END PROCESS;
 
	 Synch_out <= Sreg(1);
	 
END;