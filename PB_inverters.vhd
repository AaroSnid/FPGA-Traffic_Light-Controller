library ieee;
use ieee.std_logic_1164.all;


ENTITY PB_inverters IS PORT (
	rst_n				: in	std_logic;
	rst					: out 	std_logic;
 	pb_n_filtered		: in  	std_logic_vector (3 downto 0);
	pb					: out	std_logic_vector(3 downto 0)							 
	); 
END PB_inverters;

ARCHITECTURE ckt of PB_inverters is

BEGIN
rst <= NOT(rst_n);
pb <= NOT(pb_n_filtered);


END ckt;