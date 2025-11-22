library ieee;
use ieee.std_logic_1164.all;

library work;
use work.my_package.all;


entity adder is 
    -- DONOT CHANGE PORT
    port
    ( 
        a   : in  std_logic_vector (1 downto 0);
        b   : in  std_logic_vector (1 downto 0);
        cin : in  std_logic;
        s   : out std_logic_vector (1 downto 0);
        cout: out std_logic
    );
end;

architecture rtl of adder is
    signal cout0:std_logic; -- DONOT CHANGE THIS LINE
begin

----------------------------------
--      ADD YOUR CODE HERE      --
----------------------------------

    U1: fa
        port map(
            a => a(0),
            b => b(0),
            cin => cin,
            s => s(0),
            cout => cout0
        );

    U2: fa
        port map(
            a => a(1),
            b => b(1),
            cin => cout0,
            s=> s(1),
            cout => cout
        );

end; 


configuration adder_conf of adder is
    for rtl 
        for all : fa
            use entity work.fa(rtl);
        end for;
    end for;
end;
