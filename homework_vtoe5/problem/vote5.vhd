library ieee;
use ieee.std_logic_1164.all;
---------------------------------
entity vote5 is
    port
    (   a  : in  std_logic_vector(4 downto 0);
        f  : out std_logic );
end;

---------------------------------
-- Architecture: concurrent statements
---------------------------------
architecture concurrent_arch of vote5 is
begin

    -------------------------
    -- add your code below --
    -------------------------
    f <= (a(0) and a(1) and a(2)) or
         (a(0) and a(1) and a(3)) or
         (a(0) and a(1) and a(4)) or
         (a(0) and a(2) and a(3)) or
         (a(0) and a(2) and a(4)) or
         (a(0) and a(3) and a(4)) or
         (a(1) and a(2) and a(3)) or
         (a(1) and a(2) and a(4)) or
         (a(1) and a(3) and a(4)) or
         (a(2) and a(3) and a(4));
         
end architecture;

---------------------------------
-- Architecture: sequential statements
---------------------------------
architecture sequential_arch of vote5 is
begin

    process (a)
    -------------------------
    -- add your code below --
    -------------------------
        variable cnt: integer := 0;
    begin
        cnt := 0;
        if a(0) = '1' then
            cnt := cnt + 1;
        end if;
        if a(1) = '1' then
            cnt := cnt + 1;
        end if;
        if a(2) = '1' then
            cnt := cnt + 1;
        end if;
        if a(3) = '1' then
            cnt := cnt + 1;
        end if;
        if a(4) = '1' then
            cnt := cnt + 1;
        end if;
        if cnt >= 3 then 
            f <= '1';
        else
            f <= '0';
        end if;
    end process;

end architecture;
