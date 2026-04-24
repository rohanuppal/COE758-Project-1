library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
USE ieee.numeric_std.ALL;

entity SDRAM_controller is
    Port ( Adr_DRAM : in  STD_LOGIC_VECTOR (15 downto 0);
           WEN_DRAM : in  STD_LOGIC;
           CLOCK : in STD_LOGIC; 
			  MSTRB : in  STD_LOGIC;
           Data_IN : in  STD_LOGIC_VECTOR (7 downto 0);
           Data_OUT : out  STD_LOGIC_VECTOR (7 downto 0));
end SDRAM_controller;

architecture Behavioral of SDRAM_controller is

--Design consideration -2^15 bits all that is required for lab demo---saved compiler time

type RAM_type is array (0 to 32768) of std_logic_vector(7 downto 0);		

signal SDRAM : RAM_type := (others=>(others=>'1'));

begin
process(CLOCK)
begin	

if(rising_edge(CLOCK)) then
	if(WEN_DRAM='1') then 		--if WEN HIGH, write to SDRAM					
		if(MSTRB='1') then
			SDRAM(to_integer(unsigned(Adr_DRAM(14 downto 0)))) <= Data_IN; --insert data at address index
		end if; 
	end if;
end if;
end process;
Data_OUT <= SDRAM(to_integer(unsigned(Adr_DRAM(14 downto 0))));  --read data at address index

end Behavioral;








