library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity concat_Shifter is
    Port (
        A          : in  STD_LOGIC_VECTOR(3 downto 0);
        B          : in  STD_LOGIC_VECTOR(3 downto 0);
        Output_Bus : out STD_LOGIC_VECTOR(7 downto 0)
    );
end concat_Shifter;

architecture Behavioral of concat_Shifter is
    signal concat_vector : STD_LOGIC_VECTOR(7 downto 0);
begin

    concat_vector <= A & B;

    Output_Bus <= concat_vector(6 downto 0) & '0';

end Behavioral;