----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:32:52 06/28/2017 
-- Design Name: 
-- Module Name:    pall_adder - Behavioral 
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

entity pall_adder is
    Port ( a : in  STD_LOGIC_VECTOR (3 downto 0);
           b : in  STD_LOGIC_VECTOR (3 downto 0);
           cin : in  STD_LOGIC;
			  s:out STD_LOGIC_VECTOR(3 downto 0);
           cout : out  STD_LOGIC);
end pall_adder;

architecture Behavioral of pall_adder is

begin
process(a,b,cin)
variable c:std_logic;
begin
c:=cin;
for i in 0 to 3 loop
s(i)<=a(i)xor b(i)xor c;
c:=(a(i)and b(i))or(b(i)and c)or(c and a(i));
end loop;
cout<=c;
end process;
end Behavioral;

