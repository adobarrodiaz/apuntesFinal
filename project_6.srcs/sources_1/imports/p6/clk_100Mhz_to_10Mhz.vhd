library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity clk_100Mhz_to_10Mhz is
  port(
    clk_in1  : in  std_logic;
    clk_out1 : out std_logic
  );
end clk_100Mhz_to_10Mhz;

architecture rtl of clk_100Mhz_to_10Mhz is
  signal cnt : unsigned(3 downto 0) := (others=>'0');
  signal out_s : std_logic := '0';
begin
  process(clk_in1)
  begin
    if rising_edge(clk_in1) then
      if cnt = 9 then
        cnt <= (others=>'0');
        out_s <= not out_s;
      else
        cnt <= cnt + 1;
      end if;
    end if;
  end process;
  clk_out1 <= out_s;
end rtl;