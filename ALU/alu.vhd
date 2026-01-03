library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_unsigned.all;
use work.mainpack.all;

entity alu is
    Port ( a : in  t_data;
           b : in  t_data;
           s : in  t_alu;
	--		  cb: out std_logic;
           y : out  t_data);
end alu;

architecture Behavioral of alu is

begin
process(a,b,s)
--variable u: std_logic_vector(16 downto 0);
--variable v: std_logic_vector(16 downto 0);
--variable w: std_logic_vector(16 downto 0);
begin
case s is
 when andop=>
  y<= a and b;
 when orop=>
  y<= a or b;
 when xorop=>
  y<= a xor b;
 when notop=>
  y<= not a;
 when incop=>
  y<= a + "0000000000000001" ;
 when decop=>
  y<= a - "0000000000000001" ; 
 when addop=>
  y<=a+b;
  --u(15 downto 0):= a;
  --u(16):= '0';
  --v(15 downto 0):= b;
  --v(16):= '0';
  --w:= a+b;
  --cb<=w(16);
  --y<=w(15 downto 0);
 when subop=>
  y<=a-b;
  --u(15 downto 0):= a;
  --u(16):= '0';
  --v(15 downto 0):= b;
  --v(16):= '0';
  --w:= a-b;
  --cb<=w(16);
  --y<=w(15 downto 0); 
 when passop=>
  y<=a;
 when zeroop=>
  y<="0000000000000000" ;
end case;
end process;  

end Behavioral;

