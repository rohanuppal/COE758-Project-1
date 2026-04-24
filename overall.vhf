--------------------------------------------------------------------------------
-- Copyright (c) 1995-2011 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 13.4
--  \   \         Application : sch2hdl
--  /   /         Filename : overall.vhf
-- /___/   /\     Timestamp : 10/26/2020 14:13:02
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: sch2hdl -sympath "C:/Users/brandonho/Documents/COE 758 Labs/project1/ipcore_dir" -intstyle ise -family spartan3adsp -flat -suppress -vhdl "C:/Users/brandonho/Documents/COE 758 Labs/project1/overall.vhf" -w "C:/Users/brandonho/Documents/COE 758 Labs/project1/overall.sch"
--Design Name: overall
--Device: spartan3adsp
--Purpose:
--    This vhdl netlist is translated from an ECS schematic. It can be 
--    synthesized and simulated, but it should not be modified. 
--

library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;
library UNISIM;
use UNISIM.Vcomponents.ALL;

entity overall is
   port ( CLOCK_input : in    std_logic; 
          Reset       : in    std_logic; 
          DATA_TO_CPU : out   std_logic_vector (7 downto 0));
end overall;

architecture BEHAVIORAL of overall is
   signal XLXN_13     : std_logic_vector (15 downto 0);
   signal XLXN_14     : std_logic_vector (7 downto 0);
   signal XLXN_36     : std_logic;
   signal XLXN_37     : std_logic;
   signal XLXN_41     : std_logic;
   signal XLXN_42     : std_logic_vector (7 downto 0);
   signal XLXN_43     : std_logic_vector (15 downto 0);
   signal XLXN_45     : std_logic_vector (7 downto 0);
   signal XLXN_60     : std_logic;
   signal XLXN_61     : std_logic;
   component CPU_gen
      port ( clk     : in    std_logic; 
             rst     : in    std_logic; 
             trig    : in    std_logic; 
             wr_rd   : out   std_logic; 
             cs      : out   std_logic; 
             Address : out   std_logic_vector (15 downto 0); 
             DOut    : out   std_logic_vector (7 downto 0));
   end component;
   
   component SDRAM_controller
      port ( Adr_DRAM : in    std_logic_vector (15 downto 0); 
             Data_IN  : in    std_logic_vector (7 downto 0); 
             Data_OUT : out   std_logic_vector (7 downto 0); 
             CLOCK    : in    std_logic; 
             WEN_DRAM : in    std_logic; 
             MSTRB    : in    std_logic);
   end component;
   
   component FSM
      port ( CLOCK          : in    std_logic; 
             CS             : in    std_logic; 
             WEN            : in    std_logic; 
             input_adr      : in    std_logic_vector (15 downto 0); 
             data_IN_SDRAM  : in    std_logic_vector (7 downto 0); 
             CPU_data_IN    : in    std_logic_vector (7 downto 0); 
             WEN_SDRAM      : out   std_logic; 
             ready          : out   std_logic; 
             data_OUT_SDRAM : out   std_logic_vector (7 downto 0); 
             CPU_data_OUT   : out   std_logic_vector (7 downto 0); 
             adr_SDRAM      : out   std_logic_vector (15 downto 0); 
             memory_strobe  : out   std_logic);
   end component;
   
begin
   XLXI_3 : CPU_gen
      port map (clk=>CLOCK_input,
                rst=>Reset,
                trig=>XLXN_60,
                Address(15 downto 0)=>XLXN_13(15 downto 0),
                cs=>XLXN_37,
                DOut(7 downto 0)=>XLXN_14(7 downto 0),
                wr_rd=>XLXN_36);
   
   XLXI_8 : SDRAM_controller
      port map (Adr_DRAM(15 downto 0)=>XLXN_43(15 downto 0),
                CLOCK=>CLOCK_input,
                Data_IN(7 downto 0)=>XLXN_42(7 downto 0),
                MSTRB=>XLXN_61,
                WEN_DRAM=>XLXN_41,
                Data_OUT(7 downto 0)=>XLXN_45(7 downto 0));
   
   XLXI_9 : FSM
      port map (CLOCK=>CLOCK_input,
                CPU_data_IN(7 downto 0)=>XLXN_14(7 downto 0),
                CS=>XLXN_37,
                data_IN_SDRAM(7 downto 0)=>XLXN_45(7 downto 0),
                input_adr(15 downto 0)=>XLXN_13(15 downto 0),
                WEN=>XLXN_36,
                adr_SDRAM(15 downto 0)=>XLXN_43(15 downto 0),
                CPU_data_OUT(7 downto 0)=>DATA_TO_CPU(7 downto 0),
                data_OUT_SDRAM(7 downto 0)=>XLXN_42(7 downto 0),
                memory_strobe=>XLXN_61,
                ready=>XLXN_60,
                WEN_SDRAM=>XLXN_41);
   
end BEHAVIORAL;


