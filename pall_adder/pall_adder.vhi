
-- VHDL Instantiation Created from source file pall_adder.vhd -- 11:05:17 06/28/2017
--
-- Notes: 
-- 1) This instantiation template has been automatically generated using types
-- std_logic and std_logic_vector for the ports of the instantiated module
-- 2) To use this template to instantiate this entity, cut-and-paste and then edit

	COMPONENT pall_adder
	PORT(
		a : IN std_logic_vector(3 downto 0);
		b : IN std_logic_vector(3 downto 0);
		cin : IN std_logic;          
		s : OUT std_logic_vector(3 downto 0);
		cout : OUT std_logic
		);
	END COMPONENT;

	Inst_pall_adder: pall_adder PORT MAP(
		a => ,
		b => ,
		cin => ,
		s => ,
		cout => 
	);


