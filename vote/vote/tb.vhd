library ieee;
use ieee.std_logic_1164.all;

library work;
use work.all;

entity tb is
end entity tb;

architecture arch of tb is

    component VOTE is
        port
        (   A1, A2, A3  :   in  bit;
            F           :   out bit );
    end component VOTE;

    signal    VIN  : bit_vector(1 to 3);
    signal    VOUT : bit;    
    
begin

    VIN <= "000",
           "001" after 10 ns,
           "010" after 20 ns,
           "011" after 30 ns,
           "100" after 40 ns,
           "101" after 50 ns,
           "110" after 60 ns,
           "111" after 70 ns,
           "000" after 100 ns;
           
    DUT: vote
    port map
    (
        A1 => VIN(1),
        A2 => VIN(2),
        A3 => VIN(3),
        
        F => VOUT
    );

end architecture arch;

    

