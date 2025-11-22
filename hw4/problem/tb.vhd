library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.all;

entity tb is
end entity tb;

-- testbench
architecture sim of tb is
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

    signal cnt          : integer    :=0;  -- vector with initial value "00000"
    signal clock        : std_logic  :='0';
    signal set,reset,f  : std_logic;
    signal data         : std_logic_vector(9 downto 0) := (others=>'0');
begin
    -- gegerate clock of 100MHz 
    clock<=not clock'delayed(5 ns);
    
    -- generate vote inputs by 5-bit binary counter cnt
    process (clock) is
    begin
        if rising_edge(clock) then
            cnt<=cnt+1;
        end if;
    end process;
    --       rs76543210
    data <= "1000000000" when cnt=2  else   -- f=0
            "0100000000" when cnt=3  else   -- f=1
            "0000000000" when cnt=4  else   -- f=0
            "0000010000" when cnt=5  else   -- f=0
            "0001010000" when cnt=6  else   -- f=0
            "0001010001" when cnt=7  else   -- f=1
            "0000000111" when cnt=8  else   -- f=1
            "0000100111" when cnt=9  else   -- f=0
            "0100100111" when cnt=10 else   -- f=1
            "0000100111" when cnt=11 else   -- f=0
            "0100100111" when cnt=12 else   -- f=1
            "0000000111" when cnt=13 else   -- f=1
            "0000000000";                   

DUT: cell
    port map
    (
        clock=> clock,
        reset=> data(9),
        set  => data(8),
        din  => data(7 downto 0),
        f    => f
    );

end architecture;

