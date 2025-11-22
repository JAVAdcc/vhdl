library ieee;
use ieee.std_logic_1164.all;

library std;
use std.textio.all;

library work;
use work.all;

entity img_proc_tb is
end;
 
architecture sim of img_proc_tb is
    signal clock           : std_logic := '0';
    signal count           : integer   := 0;
    
    constant IMG_HGT       : integer := 600;
    constant IMG_WID       : integer := 422;
    
    signal shift_register  : std_logic_vector(0 to IMG_WID*2+2) := (others=>'0');
    signal filter_out      : std_logic := '0';
    signal pixel5          : std_logic_vector(4 downto 0);
    
    -- DUT
    component vote5 is
        port
        (   a  : in  std_logic_vector(4 downto 0);
            f  : out std_logic );
    end component;
    
begin
    clock<=not clock after 5 ns;
    
    -- filter
    pixel5<=shift_register(1)&shift_register(IMG_WID)&shift_register(IMG_WID+1)&shift_register(IMG_WID+2)&shift_register(IMG_WID*2+1);
DUT: vote5
    port map
    (
        a=>pixel5, -- 5 bits from image data        
        f=>filter_out
    );
    
    -- read image data from file 
    process (clock) is
        file     file_in : text open read_mode  is "img_in.txt";
        file     file_out: text open write_mode is "img_out.txt";
        
        variable txt_in, txt_out : line;
        variable val_in : integer;
    begin
        if count=IMG_HGT*IMG_WID then
            null;
        elsif rising_edge(clock) then
            -- data in
            readline(file_in,txt_in);
            read(txt_in,val_in);
            if val_in=1 then    -- put data to shift register
                shift_register <= shift_register(1 to shift_register'high) & '1';
            else 
                shift_register <= shift_register(1 to shift_register'high) & '0';
            end if;
            
            -- data out
            write(txt_out,to_bit(filter_out));
            writeline(file_out,txt_out);
            
            -- print progress
            if count mod (IMG_WID*50)=0 then
                write(txt_out, count/IMG_WID);
                writeline(output, txt_out);
            end if;
            count<=count+1;
        end if;
    end process;

end architecture;

-----------------------------
-- configuration
-----------------------------
configuration tb_conf of img_proc_tb is
    for sim
        for DUT : vote5
            use entity work.vote5(concurrent_arch);
        end for;
    end for;
end;
