library ieee ; 
use IEEE.STD_LOGIC_1164.ALL;

entity Processor_Top is
	port(
			A : in STD_LOGIC_VECTOR(3 downto 0);
			B : in STD_LOGIC_VECTOR(3 downto 0);
			Opcode : in STD_LOGIC_VECTOR(3 downto 0);
			clk : in STD_LOGIC ;
			Output_Bus : out STD_LOGIC_VECTOR (7 downto 0)
	);
	end Processor_Top;
	
architecture Structural of Processor_Top is
	
	signal add_sum : STD_LOGIC_VECTOR(3 downto 0);
	signal add_carry : STD_LOGIC ;
	
	signal inc_result : STD_LOGIC_VECTOR(3 downto 0);
	signal dec_result : STD_LOGIC_VECTOR(3 downto 0);
	
	signal sub_diff  : STD_LOGIC_VECTOR(3 downto 0);
	signal sub_carry : STD_LOGIC;
	
	signal concat_result : STD_LOGIC_VECTOR(7 downto 0);
	
	signal circular_left_result  : STD_LOGIC_VECTOR(7 downto 0);
	signal circular_right_result : STD_LOGIC_VECTOR(7 downto 0);
	
	signal merge_result : STD_LOGIC_VECTOR(7 downto 0);
	
	signal alu_select    : STD_LOGIC_VECTOR(3 downto 0);
	signal selected_value : STD_LOGIC_VECTOR(7 downto 0);
	
	signal registered_output : STD_LOGIC_VECTOR(7 downto 0);
	
	
	
		component ripple_carry_adder is 
		 Port (
		 A, B : in STD_LOGIC_VECTOR(3 downto 0);
		 Cin  : in std_logic;
       Sum  : out std_logic_vector (3 downto 0);
       Cout : out std_logic 
		 );
		 end component;
		 
		 component Increment_A is
		 Port (
			A : in STD_LOGIC_VECTOR(3 downto 0);
			Result : out STD_LOGIC_VECTOR(3 downto 0)
		 ); end component;
		 
		 component Decrement_A is
		 Port (
			A : in STD_LOGIC_VECTOR(3 downto 0);
			Result : out STD_LOGIC_VECTOR(3 downto 0)
		 ); end component;
		 
		 component subtractor is
		 Port (
        A, B : in STD_LOGIC_VECTOR(3 downto 0);
        Diff : out STD_LOGIC_VECTOR(3 downto 0);
        Cout : out STD_LOGIC
	    ); end component;
		 
		 component concat_Shifter is
		 Port (
        A          : in STD_LOGIC_VECTOR(3 downto 0);
        B          : in STD_LOGIC_VECTOR(3 downto 0);
        Output_Bus : out STD_LOGIC_VECTOR(7 downto 0)
		 );end component;
		 
		 component circularshiftBleft is
		 port (
       B : in STD_LOGIC_VECTOR(3 downto 0);
       Output_Bus : out STD_LOGIC_VECTOR(7 downto 0)
		 );end component;

		 component circularshiftBright is
		 port (
       B : in STD_LOGIC_VECTOR(3 downto 0);
       Output_Bus : out STD_LOGIC_VECTOR(7 downto 0)
		 );end component;
		
		 component Opcode_Decoder is
		 Port (
       opcode_in  : in  STD_LOGIC_VECTOR(3 downto 0);
       alu_select : out STD_LOGIC_VECTOR(3 downto 0)
		 );end component;

		 component MUX_8bit is
       port (
        opcode_sel    : in STD_LOGIC_VECTOR(3 downto 0);
        add_result    : in STD_LOGIC_VECTOR(3 downto 0);
        sub_result    : in STD_LOGIC_VECTOR(3 downto 0);
        inc_result    : in STD_LOGIC_VECTOR(3 downto 0);
        dec_result    : in STD_LOGIC_VECTOR(3 downto 0);
        rotr_result   : in STD_LOGIC_VECTOR(7 downto 0);
        rotl_result   : in STD_LOGIC_VECTOR(7 downto 0);
        merge_result  : in STD_LOGIC_VECTOR(7 downto 0);
        shiftl_result : in STD_LOGIC_VECTOR(7 downto 0);
        selected_value : out STD_LOGIC_VECTOR(7 downto 0)
       );end component;
		 
		 component Output_Register is
		 port(
		  clk      : in  STD_LOGIC;
		  data_in  : in  STD_LOGIC_VECTOR(7 downto 0);
		  data_out : out STD_LOGIC_VECTOR(7 downto 0)
		 ); end component;
		 
	begin
		
		ADD1: ripple_carry_adder
		port map (
			A => A,
			B => B,
			Cin => '0',
			Sum => add_sum,
			Cout => add_carry );
	
		INC1: Increment_A
		port map ( 
		A => A,
		Result => inc_result );
		
		DEC1: Decrement_A
		port map ( 
		A => A,
		Result => dec_result );
		
		SUB1: subtractor
	   port map (
      A => A,
		B => B,
		Diff => sub_diff,
		Cout => sub_carry);
		
		CONCAT_SHIFT1: concat_Shifter
		port map (
		A          => A,
		B          => B,
		Output_Bus => concat_result);
		
		SHIFT_LEFT1: circularshiftBleft
		port map (
		B => B,
		Output_Bus => circular_left_result);

		SHIFT_RIGHT1: circularshiftBright
		port map (
		B => B,
		Output_Bus => circular_right_result);
		
		merge_result <= A & B ;
		
		DECODER1: Opcode_Decoder
		port map (
        opcode_in  => Opcode,
        alu_select => alu_select);
		  
		MUX1: MUX_8bit
		port map (
        opcode_sel     => alu_select,
        add_result     => add_sum,
        sub_result     => sub_diff,
        inc_result     => inc_result,
        dec_result     => dec_result,
        rotr_result    => circular_right_result,
        rotl_result    => circular_left_result,
        merge_result   => merge_result,
        shiftl_result  => concat_result,
        selected_value => selected_value);
		  
		OUTPUT_REG1: Output_Register
		port map(
			clk 		=> clk,
			data_in  => selected_value,
			data_out => registered_output );
		
		Output_Bus <= registered_output;
		
	end Structural ;