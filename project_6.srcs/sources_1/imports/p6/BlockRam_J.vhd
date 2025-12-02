library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity BlockRam is
    port (
        clka, wea, ena : in STD_LOGIC;
        addra : in STD_LOGIC_VECTOR (8 downto 0);
        dina : in STD_LOGIC_VECTOR (31 downto 0);
        douta : out STD_LOGIC_VECTOR (31 downto 0)
    );
end BlockRam;

architecture Behavioral of BlockRam is

    type ram_type is array (0 to 511) of std_logic_vector (31 downto 0);
    signal ram : ram_type := 
        (
           x"00067613",
           x"02402503",
           x"02802583",
           x"00058863",
           x"00a60633",
           x"fff58593",
           x"01800002",
           x"02c02623",
           x"02000002",
           x"00000007",
           x"00000003",
           x"00000000",
           others => x"00000000"
        );

begin

    process( clka )
    begin
        if rising_edge(clka) then
            if ena = '1' then
                if wea = '1' then
                    ram(to_integer(unsigned(addra))) <= dina;
                    douta <= dina;
                else
                    douta <= ram(to_integer(unsigned(addra)));
                end if;
            end if;
        end if;
    end process;
    
end Behavioral;