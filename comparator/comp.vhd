library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.mainpack.all;

entity comp is
    Port ( a : in  t_data;
           b : in  t_data;
           s : in  t_comp;
           y : out  STD_LOGIC);
end comp;

architecture comp of comp is

begin
process(a,b,s)
begin
case s is
 when eqop=>
  if(a=b)then
   y<='1';
  else 
   y<='0';
  end if;
 when neqop=>
  if(a/=b)then
   y<='1';
  else 
   y<='0';
  end if; 
 when gtop=>
  if(a>b)then
   y<='1';
  else 
   y<='0';
  end if;  
 when ltop=>
  if(a<b)then
   y<='1';
  else 
   y<='0';
  end if; 
 when gteop=>
  if(a>=b)then
   y<='1';
  else 
   y<='0';
  end if;
 when lteop=>
  if(a<=b)then
   y<='1';
  else 
   y<='0';
  end if; 
end case;  
end process;   
end comp;

