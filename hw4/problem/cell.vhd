library ieee;
use ieee.std_logic_1164.all;

---------------------------------

entity cell is
    port
    (
        clock   : in  std_logic;
        reset   : in  std_logic;
        set     : in  std_logic;
        din     : in  std_logic_vector(7 downto 0);
        f       : out std_logic 
    );
end;

---------------------------------
architecture arch of cell is
    type state_type is (S_ALIVE, S_DEAD);
    signal state : state_type := S_DEAD;
begin

    process (clock)
    -------------------------
    -- add your code below --
    -------------------------
        variable cnt: integer :=0;
        variable alive_or_dead: bit := '1';
    begin
        if rising_edge(clock) then
            cnt:=0;
            for i in din'range loop
                if din(i) = '1' then
                    cnt := cnt + 1;
                end if;
            end loop;

            if state=S_ALIVE then
                if reset='1' or cnt<2 or cnt >3 then
                    state <= S_DEAD;
                    alive_or_dead := '0';
                else 
                    state <= S_ALIVE;
                    alive_or_dead := '1';
                end if;
            end if;

            if state=S_DEAD then
                if set='1' or cnt=3 then
                    state <= S_ALIVE;
                    alive_or_dead := '1';
                else
                    state <= S_DEAD;
                    alive_or_dead := '0';
                end if;
            end if;

            if alive_or_dead='1' then
                f <= '1';
            else f <= '0';
            end if;
        end if;
    end process;


end architecture;
