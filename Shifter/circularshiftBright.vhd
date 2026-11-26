
library ieee;
use ieee.std_logic_1164.all;

entity circularshiftBright is
    port (
        B : in std_logic_vector(3 downto 0);
        Output_Bus : out std_logic_vector(7 downto 0)
    );
end circularshiftBright;

architecture Behavioral of circularshiftBright is
begin

    Output_Bus <= "0000" & B(0) & B(3 downto 1);

end Behavioral;
