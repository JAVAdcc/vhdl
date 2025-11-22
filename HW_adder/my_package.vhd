library ieee;
use ieee.std_logic_1164.all;

package my_package is

    -- DONOT CHANGE THIS
    component adder is 
        port
        ( 
            a   : in  std_logic_vector (1 downto 0);
            b   : in  std_logic_vector (1 downto 0);
            cin : in  std_logic;
            s   : out std_logic_vector (1 downto 0);
            cout: out std_logic
        );
    end component;


----------------------------------
--      ADD YOUR CODE HERE      --
----------------------------------

    component fa is
        port
        (
            a,b,cin : in std_logic;
            s,cout  : out std_logic
        );
    end component;

end my_package; 
