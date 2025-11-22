library ieee;
use ieee.std_logic_1164.all;

library work;
use work.all;

entity fir is
    port
    (
        clock   : in std_logic;
        reset   : in std_logic;
        x       : in  integer;
        y       : out integer
    );
end;

architecture behav of fir is
    component fir_sec is
        port
        (
            clock,reset : in  std_logic;
            xin,win,yin : in  integer;
            yout        : out integer:=0
        );
    end component;
    
    type int_array is array (natural range<>) of integer;
    constant w : int_array(0 to 4) := (1,2,3,-4,-5);
    signal   s : int_array(0 to 5);
begin

    s(5)<=0;
    y<=s(0);

GEN:for n in w'range generate
-----------------------
-- put your code below
-----------------------
    fir_n : fir_sec
        port map(
            clock => clock,
            reset => reset,
            xin => x,
            win => w(n),
            yin => s(n+1),
            yout => s(n)
        );

-----------------------
    end generate;
end;

