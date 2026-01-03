----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:51:54 07/06/2017 
-- Design Name: 
-- Module Name:    shift-unit - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

package shiftpack is
subtype t_data is std_logic_vector(15 downto 0);
type t_shift_unit is(shlop,shrop,rolop,rorop,shpop);
end package shiftpack;
use work.shiftpack.all;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity shift_unit is
    Port ( x : in  t_data;
           s : in  t_shift_unit;
           y : out  t_data);
end shift_unit;

architecture Behavioral of shift_unit is

begin
process(x,s)
begin
case s is
when shlop =>
y<=x(14 downto 0)&'0';
when shrop =>
y<='0' & x(15 downto 1);
when rolop =>
y<=x(14 downto 0) & x(15);
when rorop =>
y<=x(0) & x(15 downto 1);
when shpop =>
y<=x;
end case;
end process;

end Behavioral;

