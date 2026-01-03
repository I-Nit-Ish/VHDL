library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.mainpack.all;

entity up is 
port(clk,reset,ready: in std_logic;
      vma,wrb: out std_logic;
		address: out t_data;
		data: inout t_data);
end up;

architecture up of up is
component alu is
port(a,b:in t_data;
       s:in t_alu;
       y:out t_data);
end component;
component shift is
port(x:in t_data;
     s:in t_shift;
     y:out t_data);
end component;
component comp is
port(a,b:in t_data;
       s:in t_comp;
       y:out std_logic);
end component;
component bireg is
port(x:in t_data;
     s:in std_logic;
     y:out t_data);
end component;	
component trireg is
port(x:in t_data;
     wr,rd:in std_logic;
     y:out t_data);
end component;	
component regarray is
port(x:in t_data;
     s:in t_registerarray;
	  wr,rd:in std_logic;
     y:out t_data);
end component;
component control is
    Port ( clk,reset,ready,compout: in  STD_LOGIC;
	        vma,wrb,regwr,regrd,progcntwr,progcntrd,addregsel,opregsel,outregwr,outregrd,instregsel:out std_logic;
			  shiftsel:out t_shift;
			  alusel:out t_alu;
			  regsel:out t_registerarray;
			  compsel:out t_comp;
			  instregout: in t_data);
end component;	  

signal addregsel,progcntwr,progcntrd,regwr,regrd,opregsel,outregwr,outregrd,instregsel,compout:std_logic;
signal shiftsel:t_shift;
signal alusel:t_alu;
signal regsel:t_registerarray;
signal compsel:t_comp;
signal instregout,aluout,opregout,shiftout:t_data;

begin
controlunit:control
port map(clk,reset,ready,compout,vma,wrb,regwr,regrd,progcntwr,progcntrd,
addregsel,opregsel,outregwr,outregrd,instregsel,shiftsel,alusel,
           regsel,compsel,instregout);

aluunit:alu
port map(data,opregout,alusel,aluout);
shiftunit:shift
port map(aluout,shiftsel,shiftout);
comparator:comp
port map(data,opregout,compsel,compout);
instreg:bireg
port map(data,instregsel,instregout);
opreg:bireg
port map(data,opregsel,opregout);
outreg:trireg
port map(shiftout,outregwr,outregrd,data);
progcounter:trireg
port map(data,progcntwr,progcntrd,data);
addessreg:bireg
port map(data,addregsel,address);
ram:regarray
port map(data,regsel,regwr,regrd,data);
end up;
