library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

Entity TLC_State_Machine is port(
	
	clk_input, reset, Enable, Blinker			: IN std_logic;
	NSRequest, EWRequest						: IN std_logic;
	Offline_Mode								: IN std_logic;
	
	NS_Green, NS_Yellow, Ns_Red					: OUT std_logic;
	EW_Green, EW_Yellow, EW_Red					: OUT std_logic;
	NS_CROSSINGS, EW_CROSSINGS					: OUT std_logic;
	NS_Clear, EW_Clear							: OUT std_logic;
	State_Number								: OUT std_logic_vector (3 downto 0)
	);
	
END ENTITY;

Architecture SM of TLC_State_Machine is

	TYPE STATE_NAMES IS (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15);
	
	SIGNAL current_state, next_state	:  STATE_NAMES;

Begin

hgd_Register: PROCESS (clk_input)
BEGIN
	IF(rising_edge(clk_input)) THEN
		IF (Reset = '1') THEN
			current_state <= S0;
		ELSIF (Reset = '0' AND enable = '1') THEN
			current_state <= next_State;
		END IF;
	END IF;
END PROCESS;	


Transiant: PROCESS (NSRequest, EWRequest, Current_State)
BEGIN
		CASE Current_state IS
			
			WHEN S0 => 
				
			IF (EWrequest = '1' AND NSrequest = '0') THEN
				next_state <= S6;
			ELSE
				Next_state <= S1;
			END IF;
				
			WHEN S1 => 
			
			IF (EWrequest = '1' AND NSrequest = '0') THEN
				next_state <= S6;
			ELSE
				Next_state <= S2;
			END IF;
			
			WHEN S2 => 
				Next_state <= S3;
			
			WHEN S3 => 
				Next_state <= S4;
			
			WHEN S4 => 
				Next_state <= S5;
			
			WHEN S5 => 
				Next_state <= S6;
				
			WHEN S6 => 
				Next_state <= S7;
				
			WHEN S7 => 
				Next_state <= S8;
				
			WHEN S8 => 
			
			IF (NSrequest = '1' AND EWrequest = '0') THEN
					next_state <= S14;
			ELSE	
				Next_state <= S9;
			END IF;
				
			WHEN S9 => 
			
			IF (NSrequest = '1' AND EWrequest = '0') THEN
					next_state <= S14;
			ELSE	
				Next_state <= S10;
			END IF;
				
			WHEN S10 => 
				Next_state <= S11;
				
			WHEN S11 => 
				Next_state <= S12;
				
			WHEN S12 => 
				Next_state <= S13;
				
			WHEN S13 => 
				Next_state <= S14;
				
			WHEN S14 => 
				Next_state <= S15;
				
			WHEN S15 => 
				IF (Offline_Mode = '1') THEN
					Next_state <= s15;
				ELSE
					Next_state <= S0;		
				END IF;
				
			WHEN Others => 
				Next_state <= S0;	
		
		END CASE;
END PROCESS;	


Decoder: PROCESS (Blinker, current_state) 

BEGIN

	NS_Clear <= '0';
	EW_Clear <= '0';

     CASE current_state IS
	  
         WHEN S0 =>
			NS_Green		<= Blinker;
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0000";
			
			WHEN S1 =>
			NS_Green		<= Blinker;
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0001";
			
			WHEN S2 =>
			NS_Green		<= '1';
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '1';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0010";
			
			WHEN S3 =>
			NS_Green		<= '1';
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '1';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0011";
			
			WHEN S4 =>
			NS_Green		<= '1';
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '1';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0100";
			
			WHEN S5 =>
			NS_Green		<= '1';
			NS_Yellow	<= '0';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '1';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0101";
			
			WHEN S6 =>
			NS_Green		<= '0';
			NS_Yellow	<= '1';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			NS_Clear <= '1';
			EW_Clear <= '0';
			
			State_Number <= "0110";
			
			WHEN S7 =>
			NS_Green		<= '0';
			NS_Yellow	<= '1';
			Ns_Red		<= '0';
			
			EW_Green		<= '0';
			EW_Yellow	<= '0';
			EW_Red		<= '1';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "0111";

--------- Woah, We're halfway there!

			WHEN S8 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= Blinker;
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "1000";
			
			WHEN S9 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= Blinker;
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "1001";
			
			WHEN S10 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= '1';
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '1';
			
			State_Number <= "1010";
			
			WHEN S11 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= '1';
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '1';
			
			State_Number <= "1011";
			
			WHEN S12 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= '1';
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '1';
			
			State_Number <= "1100";
			
			WHEN S13 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= '1';
			EW_Yellow	<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '1';
			
			State_Number <= "1101";
			
			WHEN S14 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			Ns_Red		<= '1';
			
			EW_Green		<= '0';
			EW_Yellow	<= '1';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			NS_Clear <= '0';
			EW_Clear <= '1';
			
			State_Number <= "1110";
			
			WHEN S15 =>
			NS_Green		<= '0';
			NS_Yellow	<= '0';
			
			EW_Green		<= '0';
			EW_Red		<= '0';
			
			NS_CROSSINGS <= '0';
			EW_CROSSINGS <= '0';
			
			State_Number <= "1111";
			
			IF (Offline_Mode = '1') THEN
			Ns_Red		<= Blinker;
			EW_Yellow	<= Blinker;
			ELSE
			Ns_Red		<= '1';
			EW_Yellow	<= '1';
			END IF;
			
	  END CASE;
 END PROCESS;

END ARCHITECTURE SM;