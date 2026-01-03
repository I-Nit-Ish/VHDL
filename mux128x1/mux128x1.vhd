----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:15:50 07/04/2017 
-- Design Name: 
-- Module Name:    mux128x1 - Behavioral 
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

package bin2int is
function bin2int(s:STD_LOGIC_VECTOR )
return integer;
end package bin2int;

package body bin2int is
function  bin2int(s:STD_LOGIC_VECTOR )
return integer is
variable v: integer;
begin
v:=0;
for i in s'range loop
if(s(i)='1')then
v:=v+(2**i);
else 
null;
end if;
end loop;
return v;
end function bin2int;
end package body bin2int;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.bin2int.all;
entity mux128x1 is
    Port ( a : in  STD_LOGIC_VECTOR (127 downto 0);
           s : in  STD_LOGIC_VECTOR (6 downto 0);
           b : out  STD_LOGIC);
end mux128x1;

architecture Behavioral of mux128x1 is

begin
b<=a(bin2int(s));

end Behavioral;

