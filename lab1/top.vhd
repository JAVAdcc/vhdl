library ieee;
use ieee.std_logic_1164.all;

entity top is
port(
    key : in std_logic_vector(0 to 3);
    clk : in std_logic;
    col : in std_logic_vector(0 to 3);
    row : out std_logic_vector(0 to 3);
    seg_left : out std_logic_vector(0 to 6);
    seg_right : out std_logic_vector(0 to 6);
    sel_left : out std_logic;
    sel_right : out std_logic
);
end entity;

architecture top_arch of top is
    signal clk40hz : std_logic;
    signal btn_num : integer range 0 to 20;
    signal row_tmp : std_logic_vector(0 to 3);
    signal rowcol : std_logic_vector(0 to 7);

    -- 1、需要分出内部process的时�
    -- 2、需要把按钮序号btn_num转换到数码管的管脚信�

    component freqdivider is
    port(
        clk : in std_logic;
        clk40hz : inout std_logic
    );
    end component;

    component seq is
    port(
        clk : in std_logic;
        seg_left : out std_logic_vector(0 to 6);
        seg_right : out std_logic_vector(0 to 6);
        sel_left : out std_logic;
        sel_right : out std_logic;
        btn_num : in integer range 0 to 20
    );
    end component;

    begin

    U1: freqdivider port map(
        clk, clk40hz
    );
    U2: seq port map(
        clk, seg_left, seg_right, sel_left, sel_right, btn_num
    );

    row <= row_tmp;
    rowcol <= row_tmp & col;

    process(clk40hz)
        variable row_num : integer := 0;
        begin
        if rising_edge(clk40hz) then
            case row_num is
                when 0 =>
                    row_tmp <= "0111";
                    row_num := 1;
                when 1 =>
                    row_tmp <= "1011";
                    row_num := 2;
                when 2 =>
                    row_tmp <= "1101";
                    row_num := 3;
                when 3 =>
                    row_tmp <= "1110";
                    row_num := 0;
            end case;
        end if;
    end process;

    process(clk40hz,rowcol,btn_num,key)
		begin
		if rising_edge(clk40hz) then
			if key = "0111" then
				btn_num <= 17;
			elsif key = "1011" then
				btn_num <= 18;
			elsif key = "1101" then
				btn_num <= 19;
			elsif key = "1110" then
				btn_num <= 20;
			else
				case rowcol is
					when "01110111" => btn_num <= 1;
					when "01111011" => btn_num <= 2;
					when "01111101" => btn_num <= 3;
					when "01111110" => btn_num <= 4;
					when "01111111" => if ((btn_num <= 4 and btn_num >= 1) or (btn_num <= 20 and btn_num >= 17)) then 
										btn_num <= 0;end if;

					when "10110111" => btn_num <= 5;
					when "10111011" => btn_num <= 6;
					when "10111101" => btn_num <= 7;
					when "10111110" => btn_num <= 8;
					when "10111111" => if ((btn_num <= 8 and btn_num >= 5) or (btn_num <= 20 and btn_num >= 17)) then 
										btn_num <= 0;end if;

					when "11010111" => btn_num <= 9;
					when "11011011" => btn_num <= 10;
					when "11011101" => btn_num <= 11;
					when "11011110" => btn_num <= 12;
					when "11011111" => if ((btn_num <= 12 and btn_num >= 9) or (btn_num <= 20 and btn_num >= 17)) then 
										btn_num <= 0;end if;

					when "11100111" => btn_num <= 13;
					when "11101011" => btn_num <= 14;
					when "11101101" => btn_num <= 15;
					when "11101110" => btn_num <= 16;
					when "11101111" => if ((btn_num <= 16 and btn_num >= 13) or (btn_num <= 20 and btn_num >= 17)) then 
										btn_num <= 0;end if;
					when others =>	btn_num <= btn_num;
				end case;	
			end if;
		end if;
	end process;
end;