class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_ODD_EVEN_1
		do
				test_ODD_EVEN_1_is_even_1
				test_ODD_EVEN_1_is_odd_1
		end

	test_ODD_EVEN_1_is_even_1
		local 
			current_object: ODD_EVEN_1
			a_x: INTEGER_32
			is_even_result: BOOLEAN
		do
			create current_object
			a_x := (- 2147483548)
			is_even_result := current_object.is_even (a_x)
		end

	test_ODD_EVEN_1_is_odd_1
		local 
			current_object: ODD_EVEN_1
			a_x: INTEGER_32
			is_odd_result: BOOLEAN
		do
			create current_object
			a_x := (- 2147483548)
			is_odd_result := current_object.is_odd (a_x)
		end

end
