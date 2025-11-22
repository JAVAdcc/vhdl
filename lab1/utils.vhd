library ieee;
use ieee.std_logic_1164.all;

entity seq is 
port(
    clk : in std_logic;
    seg_left : out std_logic_vector(0 to 6);
    seg_right : out std_logic_vector(0 to 6);
    sel_left : out std_logic;
    sel_right : out std_logic;
    btn_num : in integer range 0 to 20
);
end entity;

library ieee;
use ieee.std_logic_1164.all;

entity freqdivider is
port(
    clk : in std_logic;
    clk40hz : inout std_logic
);
end entity;

architecture seg_arch of seq is
    type seg_array is array (0 to 13) of std_logic_vector(0 to 6);
    constant seg7	:seg_array := (	"1111110",	--0
									"0110000",	--1        111
									"1101101",	--2      6     2
									"1111001",	--3      6     2
									"0110011",	--4        777
									"1011011",	--5      5     3
									"1011111",	--6      5     3
									"1110000",	--7        444
									"1111111",	--8
									"1111011",	--9
									"1110111",	--a
									"0011111",	--b
									"1001110",	--c
									"0111101");	--d
									
	begin
	process (clk)
		begin
		if rising_edge(clk) then
			case btn_num is
				when 1=> 	seg_left <= seg7(0);
							seg_right <= seg7(1);
				when 2=> 	seg_left <= seg7(0);
							seg_right <= seg7(2);
				when 3=> 	seg_left <= seg7(0);
							seg_right <= seg7(3);
				when 4=> 	seg_left <= seg7(0);
							seg_right <= seg7(4);
				when 5=> 	seg_left <= seg7(0);
							seg_right <= seg7(5);
				when 6=> 	seg_left <= seg7(0);
							seg_right <= seg7(6);
				when 7=> 	seg_left <= seg7(0);
							seg_right <= seg7(7);
				when 8=> 	seg_left <= seg7(0);
							seg_right <= seg7(8);
				when 9=> 	seg_left <= seg7(0);
							seg_right <= seg7(9);
				when 10=> 	seg_left <= seg7(1);
							seg_right <= seg7(0);
				when 11=> 	seg_left <= seg7(1);
							seg_right <= seg7(1);
				when 12=> 	seg_left <= seg7(1);
							seg_right <= seg7(2);
				when 13=> 	seg_left <= seg7(1);
							seg_right <= seg7(3);
				when 14=> 	seg_left <= seg7(1);
							seg_right <= seg7(4);
				when 15=> 	seg_left <= seg7(1);
							seg_right <= seg7(5);
				when 16=> 	seg_left <= seg7(1);
							seg_right <= seg7(6);
				when 17=> 	seg_left <= seg7(0);
							seg_right <= seg7(10);
				when 18=> 	seg_left <= seg7(0);
							seg_right <= seg7(11);
				when 19=> 	seg_left <= seg7(0);
							seg_right <= seg7(12);
				when 20=> 	seg_left <= seg7(0);
							seg_right <= seg7(13);
				when 0=>	seg_left <= seg7(0);
							seg_right <= seg7(0);
				when others=>null;
			 end case;
		end if;
		sel_left <= '0';
		sel_right <= '0';
	end process;
end seg_arch;

architecture freqdivider_arch of freqdivider is
	begin
	---------40HZ Clock---------
	process (clk)
		variable cnt1 :integer :=0;
		begin
		if rising_edge(clk) then
			if cnt1 = 150000 then
				clk40hz <= not clk40hz;
				cnt1 := 0;
			else 
				cnt1 := cnt1 + 1;
			end if;
		end if;
	end process;
    
end freqdivider_arch;