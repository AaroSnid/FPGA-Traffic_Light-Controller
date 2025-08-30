
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY LogicalStep_Lab4_top IS
   PORT
	(
    clkin_50	    : in	std_logic;							-- The 50 MHz FPGA Clockinput
	rst_n			: in	std_logic;							-- The RESET input (ACTIVE LOW)
	pb_n			: in	std_logic_vector(3 downto 0); -- The push-button inputs (ACTIVE LOW)
 	sw   			: in  	std_logic_vector(7 downto 0); -- The switch inputs
    leds			: out 	std_logic_vector(7 downto 0);	-- for displaying the the lab4 project details
	-------------------------------------------------------------
	-- you can add temporary output ports here if you need to debug your design 
	-- or to add internal signals for your simulations
	-------------------------------------------------------------
	
   seg7_data 	: out 	std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  : out	std_logic;							-- seg7 digi selectors
	seg7_char2  : out	std_logic;							-- seg7 digi selectors
	
	clkin_51  	: out	std_logic;
	sm_clken0  	: out	std_logic;
	blinky  		: out	std_logic;
	pb_n0  		: out	std_logic;
	pb_n1 	 	: out	std_logic;
	rst_n_1 	 	: out	std_logic;
	NS_a 		 	: out	std_logic;
	NS_d 		 	: out	std_logic;
	NS_g 		 	: out	std_logic;
	EW_a  		: out	std_logic;
	Ew_d 		 	: out	std_logic;
	EW_g 		 	: out	std_logic
	);
END LogicalStep_Lab4_top;

ARCHITECTURE SimpleCircuit OF LogicalStep_Lab4_top IS
   
	component segment7_mux port (
             clk        	: in  	std_logic := '0';
			 DIN2 			: in  	std_logic_vector(6 downto 0);	--bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DIN1 			: in  	std_logic_vector(6 downto 0); --bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DOUT			: out	std_logic_vector(6 downto 0);
			 DIG2			: out	std_logic;
			 DIG1			: out	std_logic
   );
   end component;

   component clock_generator port (
			sim_mode			: in boolean;
			reset				: in std_logic;
            clkin      		    : in  std_logic;
			sm_clken			: out	std_logic;
			blink		  		: out std_logic
  );
   end component;

    component pb_filters port (
			clkin				: in std_logic;
			rst_n				: in std_logic;
			rst_n_filtered	    : out std_logic;
			pb_n				: in  std_logic_vector (3 downto 0);
			pb_n_filtered	    : out	std_logic_vector(3 downto 0)							 
 );
   end component;

	component pb_inverters port (
			rst_n				: in  std_logic;
			rst				    : out	std_logic;							 
			pb_n_filtered	    : in  std_logic_vector (3 downto 0);
			pb					: out	std_logic_vector(3 downto 0)							 
  );
   end component;
	
	component TLC_State_Machine port (
				
	clk_input, reset, Enable, Blinker			: IN std_logic;
	NSRequest, EWRequest								: IN std_logic;
	Offline_Mode										: IN std_logic;
	
	NS_Green, NS_Yellow, Ns_Red					: OUT std_logic;
	EW_Green, EW_Yellow, EW_Red					: OUT std_logic;
	NS_CROSSINGS, EW_CROSSINGS						: OUT std_logic;
	NS_Clear, EW_Clear								: OUT std_logic;
	State_Number										: OUT std_logic_vector (3 downto 0)
  );
   end component;
	
	component synchronizer port(
			clk_in		: in std_logic;
			reset			: in std_logic;
			synch_in		: in std_logic;
			synch_out	: out std_logic
  );
    end component; 
	  
  component holding_register port (
			clk					: in std_logic;
			reset					: in std_logic;
			register_clr		: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
  );
  end component;			
----------------------------------------------------------------------------------------------------
	CONSTANT	sim_mode								: boolean := TRUE;  -- set to FALSE for LogicalStep board downloads																						-- set to TRUE for SIMULATIONS
	SIGNAL rst, rst_n_filtered, synch_rst				: std_logic;
	SIGNAL sm_clken, blink_sig							: std_logic; 
	SIGNAL pb_n_filtered, pb							: std_logic_vector(3 downto 0);
	SIGNAL sync_out										: std_logic_vector(1 downto 0);
	
	SIGNAL NS_Lights									: std_logic_vector(2 downto 0);
	SIGNAL EW_Lights									: std_logic_vector(2 downto 0);
	
	SIGNAL NS_Request									: std_logic;
	SIGNAL EW_Request									: std_logic;
	
	SIGNAL NS_Clear_Reg, EW_Clear_Reg					: std_logic;
	
	
BEGIN
-------------------------- Measurement signals ---------------------------------------
	
	clkin_51 	<= clkin_50;
	sm_clken0 	<= sm_clken;
	blinky 		<= blink_sig;
	pb_n0 		<= pb_n(0);
	pb_n1 		<= pb_n(1);
	rst_n_1 	<= rst_n;
	
	NS_g 		<= NS_Lights(1);
	NS_d 		<= NS_Lights(0);
	NS_a		<= NS_Lights(2);
	
	EW_g		<= EW_Lights(1);
	Ew_d		<= EW_Lights(0);
	EW_a		<= EW_Lights(2);

----------------------------------------------------------------------------------------------------
INST0: pb_filters		port map (clkin_50, rst_n, rst_n_filtered, pb_n, pb_n_filtered);
INST1: pb_inverters		port map (rst_n_filtered, rst, pb_n_filtered, pb);
INST2: synchronizer     port map (clkin_50, synch_rst, rst, synch_rst);	
INST3: clock_generator 	port map (sim_mode,  synch_rst, clkin_50, sm_clken, blink_sig);

INST4: synchronizer     port map (clkin_50, synch_rst, pb(0), sync_out(0));	
INST5: holding_register port map (clkin_50, synch_rst, NS_Clear_Reg, sync_out(0), NS_Request);

leds(1)<= NS_request;

INST6: synchronizer     port map (clkin_50, synch_rst, pb(1), sync_out(1));	
INST7: holding_register port map (clkin_50, synch_rst, EW_Clear_Reg, sync_out(1), EW_Request);

leds(3) <= EW_request;

INSTDW_Harder: segment7_mux port map (clkin_50, EW_Lights(1) & "00" & EW_Lights(0) & "00" & EW_Lights(2), NS_Lights(1) & "00" & NS_Lights(0) & "00" & NS_Lights(2), seg7_data, seg7_char1, seg7_char2);

StateM: TLC_State_Machine port map (clkin_50, synch_rst, sm_clken, blink_sig, NS_Request, EW_Request, '0', NS_Lights(0), NS_Lights(1), NS_Lights(2), EW_Lights(0), EW_Lights(1), EW_Lights(2), LEDS(0), LEDS(2), NS_Clear_Reg, EW_Clear_Reg, leds(7 downto 4));

END SimpleCircuit;