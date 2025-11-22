library ieee;
use ieee.std_logic_1164.all;

entity fir_sec is
    port
    (
        clock,reset : in  std_logic;
        xin,win,yin : in  integer;
        yout        : out integer
    );
end;

architecture behav of fir_sec is
begin
    process (clock,reset)
    begin
        if (reset='1') then
            yout<=0;
        elsif rising_edge(clock) then            
            yout<=xin*win+yin;
        end if;
    end process;
end;

