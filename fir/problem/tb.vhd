library ieee;
use ieee.std_logic_1164.all;

library std;
use std.textio.all;

library work;
use work.all;

entity tb is
end;

architecture sim of tb is
    component fir is
        port
        (
            clock   : in std_logic;
            reset   : in std_logic;
            x       : in  integer;
            y       : out integer
        );
    end component;
    
    signal clock: std_logic :='0';
    signal reset: std_logic :='1';
    signal x    : integer   :=0;
    signal y    : integer;
begin
    reset <= '1', '0' after 2 ns;
    
    -- 100MHz clock
    clock<=not clock after 5 ns;
    
    -- FIR filter
DUT: fir port map (clock, reset, x, y);
    
    process (clock,reset) is
        file     fin : text open read_mode  is "input.txt";
        file     fout: text open write_mode is "output.txt";
        variable read_line : line;
        variable out_line : line;
        variable xi : integer;

        
    -----------------------
    -- add your code below
    -----------------------
    begin
        if rising_edge(clock) then
            if not endfile(fin) then
                readline(fin, read_line);
                read(read_line, xi);

                x <= xi;

                write(out_line, y);
                writeline(fout, out_line);

            end if;
        end if;
        

    -----------------------
    end process;

end architecture;

