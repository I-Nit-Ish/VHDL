----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:34:11 07/06/2017 
-- Design Name: 
-- Module Name:    generic_and - Behavioral 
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

entity generic_and is
generic(n:natural);
    Port ( x : in  STD_LOGIC_VECTOR ((n-1) downto 0);
           y : out  STD_LOGIC);
end generic_and;

architecture Behavioral of generic_and is
begin
process(x)
variable u: std_logic;
begin
u:='1';
for i in x'range loop
u:=u and x(i);
end loop;
y<=u;
end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity main is
port(a,b,c,d,e: in std_logic;
		y:out std_logic);
end main;
architecture main of main is