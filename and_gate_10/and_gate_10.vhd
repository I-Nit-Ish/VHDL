----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:11:39 06/28/2017 
-- Design Name: 
-- Module Name:    and_gate_10 - Behavioral 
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

entity and_gate_10 is
    Port ( x : in  STD_LOGIC_VECTOR (9 downto 0);
           y : out  STD_LOGIC);
end and_gate_10;

architecture Behavioral of and_gate_10 is

begin
process(x)
variable u:std_logic;
begin
U:='1';
for i in 0 to 9 loop
u:=u and x(i);
end loop;
y<=u;
end process; 
end Behavioral;

