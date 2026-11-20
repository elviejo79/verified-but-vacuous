class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_CALCULATOR_1
		do
				test_CALCULATOR_1_calculate_1
		end

	test_CALCULATOR_1_calculate_1
		local 
			current_object: CALCULATOR_1
			a_num1: INTEGER_32
			a_num2: INTEGER_32
			a_operator: CHARACTER_8
			calculate_result: INTEGER_32
		do
			create current_object
			a_num1 := (- 2147468317)
			a_num2 := 1
			a_operator := 37
			calculate_result := current_object.calculate (a_num1, a_num2, a_operator)
		end

end
