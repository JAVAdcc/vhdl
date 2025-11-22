library ieee;
use ieee.std_logic_1164.all;
---------------------------------
entity fa is
    port
    (
        a,b,cin  : in  std_logic;
        s,cout   : out std_logic
    );
end;
---------------------------------
architecture rtl of fa is
begin
    cout <= (a and b) or (b and cin) or (a and cin);
    s    <= (a xor b) xor cin; 
end;

