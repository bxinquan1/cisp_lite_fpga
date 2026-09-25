-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
-- Tool Version Limit: 2022.04
-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity cisp_lite_cvip_dscale_h_8_1_4096_4096_3_165169174_Pipeline_cols_loop_p_ZL17_dscale_cubicud is 
    generic(
             DataWidth     : integer := 8; 
             AddressWidth     : integer := 6; 
             AddressRange    : integer := 64
    ); 
    port (
          address0      : in std_logic_vector(AddressWidth-1 downto 0); 
          ce0       : in std_logic; 
          q0         : out std_logic_vector(DataWidth-1 downto 0);
          address1      : in std_logic_vector(AddressWidth-1 downto 0); 
          ce1       : in std_logic; 
          q1         : out std_logic_vector(DataWidth-1 downto 0);
          reset     : in std_logic;
          clk       : in std_logic
    ); 
end entity; 


architecture rtl of cisp_lite_cvip_dscale_h_8_1_4096_4096_3_165169174_Pipeline_cols_loop_p_ZL17_dscale_cubicud is 

signal address0_tmp : std_logic_vector(AddressWidth-1 downto 0); 
signal address1_tmp : std_logic_vector(AddressWidth-1 downto 0); 
type mem_array is array (0 to AddressRange-1) of std_logic_vector (DataWidth-1 downto 0); 
signal mem : mem_array := (
    0 to 2=> "10000000", 3 to 4=> "01111111", 5 to 6=> "01111110", 7 => "01111101", 
    8 => "01111011", 9 => "01111010", 10 to 11=> "01111000", 12 => "01110110", 
    13 => "01110100", 14 => "01110011", 15 => "01110001", 16 => "01101111", 
    17 => "01101101", 18 => "01101011", 19 => "01101000", 20 => "01100110", 
    21 => "01100100", 22 => "01100010", 23 => "01011111", 24 => "01011101", 
    25 => "01011010", 26 => "01011000", 27 => "01010110", 28 => "01010011", 
    29 => "01010000", 30 => "01001101", 31 => "01001011", 32 => "01001000", 
    33 => "01000101", 34 => "01000010", 35 => "01000000", 36 => "00111101", 
    37 => "00111011", 38 => "00110111", 39 => "00110100", 40 => "00110010", 
    41 => "00101110", 42 => "00101100", 43 => "00101010", 44 => "00100110", 
    45 => "00100100", 46 => "00100010", 47 => "00011111", 48 => "00011101", 
    49 => "00011011", 50 => "00011000", 51 => "00010110", 52 => "00010100", 
    53 => "00010010", 54 => "00001111", 55 => "00001110", 56 => "00001100", 
    57 => "00001011", 58 => "00001001", 59 => "00000110", 60 => "00000101", 
    61 => "00000100", 62 => "00000010", 63 => "00000001" );


begin 


memory_access_guard_0: process (address0) 
begin
      address0_tmp <= address0;
--synthesis translate_off
      if (CONV_INTEGER(address0) > AddressRange-1) then
           address0_tmp <= (others => '0');
      else 
           address0_tmp <= address0;
      end if;
--synthesis translate_on
end process;

memory_access_guard_1: process (address1) 
begin
      address1_tmp <= address1;
--synthesis translate_off
      if (CONV_INTEGER(address1) > AddressRange-1) then
           address1_tmp <= (others => '0');
      else 
           address1_tmp <= address1;
      end if;
--synthesis translate_on
end process;

p_rom_access: process (clk)  
begin 
    if (clk'event and clk = '1') then
        if (ce0 = '1') then 
            q0 <= mem(CONV_INTEGER(address0_tmp)); 
        end if;
        if (ce1 = '1') then 
            q1 <= mem(CONV_INTEGER(address1_tmp)); 
        end if;
    end if;
end process;

end rtl;

