----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    21:59:27 07/14/2017 
-- Design Name: 
-- Module Name:    project - Behavioral 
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
package mainpack is
 subtype t_data is std_logic_vector(15 downto 0);
 subtype t_registerarray is std_logic_vector(2 downto 0);
 type t_alu is (andop,orop,xorop,notop,incop,decop,addop,subop,passop,zeroop);
 type t_shift is (shlop,shrop,rolop,rorop,shpop);
 type t_comp is(gtop,ltop,gteop,lteop,eqop,neqop);
 type state is(reset1,reset2,reset3,reset4,reset5,reset6,add1,add2,add3,add4,add5,add6,incpc1,incpc2,incpc3,incpc4,incpc5,
                incpc6,mov1,mov2,mov3,mov4,inc1,mvi1,mvi2,mvi3,mvi4,mvi5,mvi6,load1,load2,load3,load4,load5,load6,
					 load7,load8,decode,jump1);
end package mainpack;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.mainpack.all;

entity control is
    Port ( clk,reset,ready,compout: in  STD_LOGIC;
	        vma,wrb,regwr,regrd,progcntwr,progcntrd,addregsel,opregsel,outregwr,outregrd,instregsel:out std_logic;
			  shiftsel:out t_shift;
			  alusel:out t_alu;
			  regsel:out t_registerarray;
			  compsel:out t_comp;
			  instregout: in t_data);
end control;

architecture Behavioral of control is
signal pstate,nstate: state;
begin

process(clk,reset)
begin
if(reset='1')then
 pstate<=reset1;
elsif(clk='1' and clk'event)then
 pstate<=nstate;
else 
 null;
end if;
end process;

process(pstate,ready)
begin
vma<='0'; wrb<='0';
regwr<='0'; regrd<='0';
progcntrd<='0'; progcntwr<='0';
addregsel<='0'; opregsel<='0';
outregwr<='0'; outregrd<='0';
instregsel<='0'; 
case pstate is

when reset1=>
 alusel<=zeroop;
 shiftsel<=shpop;
 nstate<=reset2;
when reset2=>
 outregwr<='1';
 nstate<=reset3;
when reset3=>
 outregrd<='1';
 nstate<=reset4;
when reset4=>
 outregrd<='1';
 progcntwr<='1';
 addregsel<='1'; 
 wrb<='0';
 nstate<=reset5;
when reset5=>
 wrb<='0';
 vma<='1';
 nstate<=reset6;
when reset6=>
 vma<='1';
 if(ready='1')then
  instregsel<='1';
  nstate<=decode;
 else
  nstate<=reset6;
 end if;

when decode=>
 case instregout(15 downto 11)is
  when "00000"=>
   nstate<=mov1;
  when "00001"=>
   nstate<=inc1;
  when "00010"=>
   nstate<=mvi1;
  when "00100"=>
   nstate<=jump1;
  when others=>
   nstate<=incpc1;
 end case;

when add1=>
 regsel<=instregout(5 downto 3);
 regrd<='1';
 nstate<=add2;
when add2=> 
 regrd<='1';
 opregsel<='1';
 nstate<=add3;
when add3=>  
 regsel<=instregout(2 downto 0);
 regrd<='1';
 alusel<=addop;
 shiftsel<=shpop;
 nstate<=add4;
when add4=>
 outregwr<='1';
 nstate<=add5;
when add5=>
 outregrd<='1';
 nstate<=add6;
when add6=>
 outregrd<='1';
 regsel<=instregout(2 downto 0);
 regwr<='1';
 nstate<=incpc1;

when incpc1=>
 progcntrd<='1';
 alusel<=incop;
 shiftsel<=shpop;
 nstate<=incpc2;
when incpc2=>
 progcntrd<='1';
 outregwr<='1';
 nstate<=incpc3;
when incpc3=>
 outregrd<='1';
 nstate<=incpc4;
when incpc4=>
 progcntrd<='1';
 addregsel<='1';
 nstate<=incpc5;
when incpc5=>
 wrb<='0';
 vma<='1';
 nstate<=incpc6;
when incpc6=>
 if(ready='1')then
  nstate<=decode;
 else
  nstate<=incpc6;
 end if;

when mov1=>
 regsel<=instregout(5 downto 3);
 regrd<='1';
 alusel<=passop;
 shiftsel<=shpop;
 nstate<=mov2;
when mov2=>
 regrd<='1';
 outregwr<='1';
 nstate<=mov3;
when mov3=>
 outregrd<='1';
 nstate<=mov4;
when mov4=>
 outregrd<='1';
 regsel<=instregout(2 downto 0);
 regwr<='1';
 nstate<=incpc1;

when inc1=>
 regsel<=instregout(2 downto 0);
 regrd<='1';
 alusel<=incop;
 shiftsel<=shpop;
 nstate<=mov2;

when mvi1=>
 progcntrd<='1';
 alusel<=incop;
 shiftsel<=shpop;
 nstate<=mvi2;
when mvi2=>
 progcntrd<='1';
 outregwr<='1';
 nstate<=mvi3;
when mvi3=>
 outregrd<='1';
 nstate<=mvi4;
when mvi4=>
 outregrd<='1';
 progcntwr<='1';
 addregsel<='1';
 nstate<=mvi5;
when mvi5=>
 wrb<='1';
 vma<='1';
 nstate<=mvi6;
when mvi6=>
 if(ready='1')then
  regsel<=instregout(2 downto 0); 
  regwr<='1';
 nstate<=incpc1;
 else
  nstate<=mvi6;end if;
 
when load1=>
 progcntrd<='1';
 alusel<=incop;
 shiftsel<=shpop;
 nstate<=load2;
when load2=>
 outregrd<='1';
 nstate<=load3;
when load3=>
 outregrd<='1';
 nstate<=load4;
when load4=>
 outregrd<='1';
 progcntwr<='1';
 addregsel<='1';
 nstate<=load5; 
when load5=>
 wrb<='0';
 vma<='1';
 nstate<=load6;
when load6=>
 if(ready='1')then
  addregsel<='1';
  nstate<=load7;
 else
  nstate<=load6; 
 end if; 
when load7=>
 wrb<='0';
 vma<='1';
 nstate<=load8;
when load8=>
 if(ready='1')then
  regsel<=instregout(2 downto 0);
  regwr<='1';
  nstate<=incpc1;
 else
  nstate<=load8;
 end if;
 
when others=>
 null;
end case;
end process; 
  
end Behavioral;


