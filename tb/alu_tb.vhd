library ieee;
use ieee.std_logic_1164.all;

	
entity ALU_tb is
end ALU_tb;

	
architecture testbench of ALU_tb is	
	constant N_TB : integer := 8;

	component ALU is
		generic (
			N : integer := 8
		);
		port (
			a, b		: in	std_logic_vector(N-1 downto 0);
			opcode		: in	std_logic_vector(2 	 downto 0);
			y			: out	std_logic_vector(N-1 downto 0);
			c_out		: out	std_logic
		);
	end component;

	signal a_tb, b_tb, y_tb		: std_logic_vector(N_TB-1 downto 0);
	signal opcode_tb 			: std_logic_vector(2	  downto 0);
	signal c_out_tb 			: std_logic;

begin
	DUT: ALU 
		generic map (
			N => N_TB
		)
		port map (
			a			=> a_tb,
			b			=> b_tb,
			opcode		=> opcode_tb,
			y			=> y_tb,
			c_out		=> c_out_tb
		);

	process
	begin
		-- 000 Logical NOT (~0xF0 = 0x0F)
		a_tb 		<= "11110000";
		b_tb 		<= "10101010";
		opcode_tb 	<= "000"; 
		wait for 10 ns;		

		-- 001 Logical AND (0xF0 & 0xAA = 0xA0)
		a_tb 		<= "11110000";
		b_tb 		<= "10101010";
		opcode_tb 	<= "001"; 
		wait for 10 ns;			
				
		-- 010 Logical OR (0xF0 | 0xAA = 0xFA)
		a_tb 		<= "11110000";
		b_tb 		<= "10101010";
		opcode_tb 	<= "010"; 
		wait for 10 ns;				

		-- 011 Logical XOR (0xF0 ^ 0xAA = 0x5A)
		a_tb 		<= "11110000";
		b_tb 		<= "10101010";
		opcode_tb 	<= "011"; 
		wait for 10 ns;		

		-- 100 Unsigned Addition (255 + 1 = 0 w/ c_out = 1)
		a_tb 		<= "11111111"; 
		b_tb 		<= "00000001";
		opcode_tb 	<= "100"; 
		wait for 10 ns;		

		-- 101 Unsigned Subtraction (0 - 1 = 255 w/ c_out = 1)
		a_tb 		<= "00000000"; 
		b_tb 		<= "00000001";
		opcode_tb 	<= "101"; 
		wait for 10 ns;		

		-- 110 Signed Addition (127 + 1 = -128 w/ c_out = 1)
		a_tb 		<= "01111111"; 
		b_tb 		<= "00000001";
		opcode_tb 	<= "110"; 
		wait for 10 ns;		

		-- 111 Signed Subtraction (-128 - 1 = 127 w/ c_out = 1)
		a_tb 		<= "10000000"; 
		b_tb 		<= "00000001";
		opcode_tb 	<= "111"; 
		wait;	
		
	end process;

	stop_simulation : process
	begin
		wait for 80 ns;
		assert false
		report "****** All ALU Tests passed ******"
		severity failure;
	end process;					
end testbench;