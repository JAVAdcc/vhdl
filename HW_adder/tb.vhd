library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.my_package.all;

---------------------------------
entity tb is
end entity tb;

---------------------------------
-- testbench
architecture sim of tb is

    signal cnt          : std_logic_vector(4 downto 0):=(others=>'0');  -- vector with initial value "00000"
    signal clock        : std_logic :='0';
    signal sum          : std_logic_vector(1 downto 0);
    signal cout         : std_logic;

begin
    -- gegerate clock of 100MHz 
    clock<=not clock'delayed(5 ns);
    
    -- generate vote inputs by 5-bit binary counter cnt
    process (clock) is
    begin
        if rising_edge(clock) then
            cnt<=std_logic_vector(unsigned(cnt)+1);
        end if;
    end process;

DUT: adder
    port map (cnt(3 downto 2),cnt(1 downto 0),cnt(4),sum,cout);

end architecture;

---------------------------------
configuration tb_conf of tb is
    for sim
        for DUT : adder
            use configuration work.adder_conf;
        end for;
    end for;
end;
