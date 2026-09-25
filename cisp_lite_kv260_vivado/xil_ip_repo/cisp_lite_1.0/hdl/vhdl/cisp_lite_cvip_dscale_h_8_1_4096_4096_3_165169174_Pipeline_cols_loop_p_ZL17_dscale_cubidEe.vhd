-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
-- Tool Version Limit: 2022.04
-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity cisp_lite_cvip_dscale_h_8_1_4096_4096_3_165169174_Pipeline_cols_loop_p_ZL17_dscale_cubidEe is 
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


architecture rtl of cisp_lite_cvip_dscale_h_8_1_4096_4096_3_165169174_Pipeline_cols_loop_p_ZL17_dscale_cubidEe is 

signal address0_tmp : std_logic_vector(AddressWidth-1 downto 0); 
signal address1_tmp : std_logic_vector(AddressWidth-1 downto 0); 
type mem_array is array (0 to AddressRange-1) of std_logic_vector (DataWidth-1 downto 0); 
signal mem : mem_array := (
    0 => "00000000", 1 => "00000001", 2 => "00000010", 3 => "00000100", 
    4 => "00000101", 5 => "00000110", 6 => "00001000", 7 => "00001010", 
    8 => "00001100", 9 => "00001110", 10 => "00010000", 11 => "00010010", 
    12 => "00010100", 13 => "00010110", 14 => "00011000", 15 => "00011011", 
    16 => "00011101", 17 => "00011111", 18 => "00100010", 19 => "00100101", 
    20 => "00100111", 21 => "00101010", 22 => "00101100", 23 => "00101111", 
    24 => "00110010", 25 => "00110101", 26 => "00110111", 27 => "00111010", 
    28 => "00111101", 29 => "01000000", 30 => "01000010", 31 => "01000101", 
    32 => "01001000", 33 => "01001011", 34 => "01001101", 35 => "01010000", 
    36 => "01010011", 37 => "01010101", 38 => "01011000", 39 => "01011011", 
    40 => "01011101", 41 => "01100000", 42 => "01100010", 43 => "01100100", 
    44 => "01100111", 45 => "01101001", 46 => "01101011", 47 => "01101101", 
    48 => "01101111", 49 => "01110001", 50 => "01110011", 51 => "01110100", 
    52 => "01110110", 53 => "01111000", 54 => "01111001", 55 => "01111010", 
    56 => "01111011", 57 => "01111100", 58 => "01111101", 59 => "01111110", 
    60 to 61=> "01111111", 62 to 63=> "10000000" );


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

