library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library std;
use std.textio.all;

library work;
use work.all;

entity GoL_tb is
end entity;

-- testbench
architecture sim of GoL_tb is
    -- user circuit
    component cell is
    port
    (
        clock   : in  std_logic;
        reset   : in  std_logic;
        set     : in  std_logic;
        din     : in  std_logic_vector(7 downto 0);
        f       : out std_logic 
    );
    end component;

    procedure print(msg : string) is
      variable l : line;
    begin
      write(l, msg);
      writeline(output, l);
    end procedure;

    signal clock : std_logic :='0';
    signal reset : std_logic :='1';
    signal cnt   : integer := 0;
    
    type std_logic_16x16 is array (0 to 15) of std_logic_vector(0 to 15);
    signal data, init : std_logic_16x16;
    constant init_pattern : std_logic_16x16 :=
    (
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000011000000",
        "0000000110000000",
        "0000000010000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000",
        "0000000000000000"
    );  -- https://pi.math.cornell.edu/~lipa/mec/lesson6.html
    
    type std_logic_256x8 is array (0 to 255) of std_logic_vector(7 downto 0);
    signal din_all : std_logic_256x8;
    
begin
    -- clock and clock counter 
    clock<=not clock'delayed(5 ns);
    process(clock)
    begin
        if rising_edge(clock) then
            cnt<=cnt+1;
        end if;
    end process;
    
    init <= (others=>(others=>'0')),
             init_pattern           after 10 ns,
            (others=>(others=>'0')) after 20 ns;
    reset<= '1', 
            '0' after 10 ns;
    
    -- Life game array
COL:for x in 0 to 15 generate
ROW:    for y in 0 to 15 generate
U:          cell port map 
            (
                clock => clock,
                reset => reset,
                set   => init(y)(x),
                din   => din_all(y*16+x),
                f     => data(y)(x)
            );
            din_all(y*16+x)<=(data((y-1) mod 16)((x-1) mod 16)&
                              data((y  ) mod 16)((x-1) mod 16)&
                              data((y+1) mod 16)((x-1) mod 16)&
                              data((y-1) mod 16)((x  ) mod 16)&
                              data((y+1) mod 16)((x  ) mod 16)&
                              data((y-1) mod 16)((x+1) mod 16)&
                              data((y  ) mod 16)((x+1) mod 16)&
                              data((y+1) mod 16)((x+1) mod 16));
        end generate;
    end generate;
    
    -- print progress
    process(cnt)
        variable txt_out : line;
    begin
        write(txt_out, cnt);
        writeline(output, txt_out);
        for y in 0 to 15 loop
            for x in 0 to 15 loop
                if data(y)(x)='1' then
                    write(txt_out, 'O');
                else
                    write(txt_out, ' ');
                end if;
            end loop;
            writeline(output, txt_out);
        end loop;
        print("----------------");
    end process;

end architecture;

