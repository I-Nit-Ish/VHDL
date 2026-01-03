library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity trireg is
    Port ( x : in  STD_LOGIC_VECTOR (15 downto 0);
           y : out STD_LOGIC_VECTOR (15 downto 0);
           wr : in  STD_LOGIC;
           rd : in  STD_LOGIC);
end trireg;

architecture Behavioral of trireg is
signal u: std_logic_vector(15 downto 0);
begin
process(wr)
begin
if(wr='1' and wr'event)then
u<=x;
else
null;
end if;
y<=u;
end process;
process(rd,u)
begin 
if(rd='1')then
y<=u;
else
y<="ZZZZZZZZZZZZZZZZ";
end if;
end process;
end Behavioral;

