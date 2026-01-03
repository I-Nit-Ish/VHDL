----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:45:34 07/08/2017 
-- Design Name: 
-- Module Name:    reg_array - Behavioral 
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

entity reg_array is
    Port ( x : in  STD_LOGIC_VECTOR (15 downto 0);
           s : in  STD_LOGIC_VECTOR (2 downto 0);
           y : out  STD_LOGIC_VECTOR (15 downto 0);
           wr : in  STD_LOGIC;
           rd : in  STD_LOGIC);
end reg_array;

architecture Behavioral of reg_array is
signal a,b,c,d,e,f,g,h:std_logic_vector(15 downto 0);
begin
process(wr)
begin
if(wr='1' and wr'event)then
case s is
when "000" =>
A<=x;
when "001" =>
b<=x;
when "010" =>
c<=x;
when "011" =>
d<=x;
when "100" =>
e<=x;
when "101" =>
f<=x;
when "110" =>
g<=x;
when "111" =>
h<=x;
when others =>
null;
end case;
else
null;
end if;
end process;
process(rd,a,b,c,d,e,f,g,h)
begin
if(rd='1')then
case s is
when "000" =>
Y<=a;
when "001" =>
Y<=b;
when "010" =>
Y<=c;
when "011" =>
y<=d;
when "100" =>
y<=e;
when "101" =>
y<=f;
when "110" =>
y<=g;
when "111" =>
y<=h;
when others =>
null;
end case;
else
y<="ZZZZZZZZZZZZZZZZ";
end if;
end process;
end Behavioral;

