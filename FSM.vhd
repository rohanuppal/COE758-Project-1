library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;


entity FSM is
    Port (
	 CLOCK: STD_LOGIC; 
	 input_adr : in  STD_LOGIC_VECTOR(15 downto 0);
	 data_IN_SDRAM : in STD_LOGIC_VECTOR(7 downto 0);
	 data_OUT_SDRAM : out STD_LOGIC_VECTOR(7 downto 0);
	 CPU_data_IN: in STD_LOGIC_VECTOR(7 downto 0);
	 CPU_data_OUT: out STD_LOGIC_VECTOR(7 downto 0);
	 CS: in STD_LOGIC;
	 WEN: in STD_LOGIC;
	 WEN_SDRAM : out STD_LOGIC; 
	 memory_strobe : out STD_LOGIC; 
	 ready: out STD_LOGIC; 
	 adr_SDRAM : out STD_LOGIC_VECTOR(15 downto 0)
	 
	 );
end FSM;

architecture Behavioral of FSM is

-------------------------------------------------------------------------------------------------------------
---TAG parameters
-------------------------------------------------------------------------------------------------------------
	signal tag : STD_LOGIC_VECTOR(7 downto 0);
	signal index : STD_LOGIC_VECTOR(2 downto 0);
	signal offset : STD_LOGIC_VECTOR(4 downto 0); 
-------------------------------------------------------------------------------------------------------------
--SRAM paramenters
-------------------------------------------------------------------------------------------------------------

--There is 8 bit position, each bit position refers to an index value of the SRAM
	signal dirtybit : STD_LOGIC_VECTOR (7 downto 0) := "00000000"; --initialize to zero
	signal validbit : STD_LOGIC_VECTOR (7 downto 0) := "00000000"; --"                   "
	
--Tag Register Block
-- 8 memory block position w/ 32 words each
	type register_type is array(7 downto 0) of STD_LOGIC_VECTOR(7 downto 0);	--create register of index 8 for 8 memory block
	signal tag_register_block : register_type:=((others => (others => '0'))); --initialize with zeros
	
	signal WEN_SRAM : STD_LOGIC_VECTOR(0 DOWNTO 0):= "0";
   signal adr_SRAM, din_sram, dout_sram : STD_LOGIC_VECTOR (7 downto 0);
	signal data_IN_SRAM:STD_LOGIC_VECTOR(7 downto 0); 
   signal data_OUT_SRAM:STD_LOGIC_VECTOR(7 downto 0); 
-------------------------------------------------------------------------------------------------------------
--SDRAM paramenters
-------------------------------------------------------------------------------------------------------------
	signal strobe_flag: integer := 0;
	signal memory_offset: STD_LOGIC_VECTOR(4 downto 0) := "00000";
-------------------------------------------------------------------------------------------------------------
--FSM paramenters
-------------------------------------------------------------------------------------------------------------
type allocations is (Hit_Write, Hit_Read, Miss);
type cache_FSM is (PROCESSOR_REQUEST, Compare_TAG, HIT, MISS, Write_to_SDRAM, Write_from_SDRAM); --assign states 
signal state: cache_FSM;

signal present_state :cache_FSM; 
-------------------------------------------------------------------------------------------------------------
--BLOCK RAM
-------------------------------------------------------------------------------------------------------------
COMPONENT SRAM
  PORT (
    clka : IN STD_LOGIC;
    wea : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    addra : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    dina : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    douta : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
  );
END COMPONENT;


begin

your_instance_name : SRAM --port map 
  PORT MAP (
    clka => CLOCK,
    wea => WEN_SRAM,
    addra => adr_SRAM,
    dina => data_IN_SRAM,
    douta => data_OUT_SRAM
  );


process(CLOCK)
begin


if(rising_edge(CLOCK)) then
		
		state <= Compare_TAG; --CPU-gen starts by supplying address, so start from Compare_TAG state 

--since VHDL is sequential, "state" assigned on first iteration, executed on 2nd iteration as "next state"
-- Reasoning, this avoid overwritting state and allows more flexibility in coding. 		


	for I in 0 to 1 loop 
		
	   case(present_state) is
			
			WHEN PROCESSOR_REQUEST =>
					
				ready <='1'; 				-- request CPU address input
				if(CS = '1') then 		-- cache clock
				state <= Compare_TAG;
				end if;
					
			
			WHEN Compare_TAG =>
				
				ready <= '0';						    --set "not ready" until sent address is processed 
				tag <= input_adr(15 downto 8);	 --determine WORD ADDRESS REGISTER FIELDS
				index <= input_adr(7 downto 5);
				offset <= input_adr(4 downto 0);
						
				adr_SRAM(7 downto 5) <= index; --preload address from CPU TO SRAM, DO NOT include offset---determined at time of transfer 
				adr_SDRAM(15 downto 5) <= input_adr(15 downto 5); --preload address from CPU TO SDRAM  tag + index, DO NOT include offset---determined at time of transfer 
						
						--compare input address tag & index to current values in SRAM
				if((validbit(to_integer(unsigned(index))) = '1') AND (tag_register_block(to_integer(unsigned(index)))= tag )) then
								
					state <=HIT; -- TAG found 
								
				else                  
					state <=MISS; --address not found
								
				end if;
				
			WHEN HIT =>   --TAG found
				
				if (WEN ='1') then --rewritting already existing block -- request from CPU
					
					dirtybit(to_integer(unsigned(index))) <= '1';	--because writing must identify block as modified 
					validbit(to_integer(unsigned(index))) <= '1';   --because writing to index, the block must updated to occupied 
					
					--send data to CPU, address already preloaded in Compare_TAG state
					data_IN_SRAM <= CPU_data_IN;  
					WEN_SRAM <= "1"; --prepare SRAM for write 
					adr_SRAM(4 downto 0) <= offset; 
					state <= PROCESSOR_REQUEST;
					
				elsif(WEN ='0') then --read block and send to CPU
					
					--send data to CPU, address already preloaded in Compare_TAG state
					CPU_data_OUT <= data_out_SRAM; 
					WEN_SRAM <= "0"; --read only
					adr_SRAM(4 downto 0) <= offset; 
					state <= PROCESSOR_REQUEST;
					
				end if;			
					
			WHEN MISS => --TAG not found
			
				if(((validbit(to_integer(unsigned(index)))) = '1') AND ((dirtybit(to_integer(unsigned(index))))= '1')) then-- cache values for address modified, update SDRAM first
					
					state <= Write_to_SDRAM;
				
				else   -- address in cache not present, add data corresponding to address in SDRAM
				
					state<= Write_from_SDRAM; 
				
				end if;
			
			WHEN Write_to_SDRAM =>
				 
				if((to_integer(unsigned(memory_offset)))>=31) then	--32 words per block to write "Memory Strobe" every other clock as per manual.
					
					memory_offset <= "00000";         --reset memory offset to 0, start position
					
					strobe_flag <= 0; 
					
					dirtybit(to_integer(unsigned(index))) <= '0'; -- block copied to SDRAM, free to overwrite
					
					state <= Write_from_SDRAM;
					
				else -- insert pause between blocks being written to toggle memory strobe per lab manual instructions
				
						if(strobe_flag = 0) then --apply memory strobe on alternate loop count
							
							strobe_flag <= 1;
							
							memory_strobe <= '0'; 
						
						else
							
							memory_strobe <= '1'; 
							
							strobe_flag <= 0; 
							
							WEN_SRAM <= "0"; --don't allow modification to SRAM
							
							WEN_SDRAM <= '1'; --prepare DRAM for writing 
							
							--address already preloaded during during Compare_TAG state, w/o offset 
							adr_SDRAM(4 downto 0) <= memory_offset;  --start with address offset 0000 for DRAM write operation  
							
							--determine SRAM address to output to SDRAM
			 				
							--tag + index  not required because it doesn't change---already preloaded in tag_compare state
						
							adr_SRAM(4 downto 0) <= memory_offset; --iterate through block by incrementing offset
							 
						   data_OUT_SDRAM <= data_OUT_SRAM; --send data from SRAM to SDRAM
							
							memory_offset <=STD_LOGIC_VECTOR(unsigned(memory_offset)+1);  --increment to memory offset to next word 
							
							end if;
							
				end if;

			WHEN Write_from_SDRAM =>
			
				if((to_integer(unsigned(memory_offset)))>=31) then	--32 words per block to write "Memory Strobe" every other clock as per manual.
					
					strobe_flag <=0; --start strobing from zero as per lab manual timing chart
					
					validbit(to_integer(unsigned(index)))<= '1'; -- block write complete, tag register complete, now valid
					
					tag_register_block(to_integer(unsigned(index))) <= tag; --writing block complete, update tag
					
					memory_offset <= "00000";         --reset memory offset to 0, start position 
				
					state <= HIT;
						
							
		
				else 
						
						if(strobe_flag = 0) then
							
							strobe_flag <= 1;
							
							memory_strobe <= '0';
							
						else
								adr_SDRAM(4 downto 0) <= memory_offset; 
								
								memory_strobe <= '1';
								
								WEN_SDRAM <= '0'; 		--writing to SDRAM not allowed during copying process
								
								
								--tag not required because it doesn't change , only index location needs to be specified 
								adr_SRAM(7 downto 5) <= index;
								
								adr_SRAM(4 downto 0) <= memory_offset;
								
								WEN_SRAM <= "1"; -- prepare SRAM for writting 
								
								data_IN_SRAM <= data_IN_SDRAM;  --sent data from SDRAM to SRAM
								
								memory_offset <=STD_LOGIC_VECTOR(unsigned(memory_offset)+1); --increment to memory offset to next word 
								
						end if;
						
				end if;
			
	end case;
	
present_state <= state; --assign next_state to be executed in case statement 
end loop; 

end if; 				 					 
end process; 
end Behavioral;






