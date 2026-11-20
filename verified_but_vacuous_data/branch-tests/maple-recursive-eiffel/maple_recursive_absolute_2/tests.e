class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_ABSOLUTE_2
		do
				test_MAPLE_RECURSIVE_ABSOLUTE_2_abs_1
				test_MAPLE_RECURSIVE_ABSOLUTE_2_abs_2
		end

	test_MAPLE_RECURSIVE_ABSOLUTE_2_abs_1
		local 
			current_object: MAPLE_RECURSIVE_ABSOLUTE_2
			x: INTEGER_32
			abs_result: INTEGER_32
		do
			create current_object
			x := 100
			abs_result := current_object.abs (x)
		end

	test_MAPLE_RECURSIVE_ABSOLUTE_2_abs_2
		local 
			current_object: MAPLE_RECURSIVE_ABSOLUTE_2
			x: INTEGER_32
			abs_result: INTEGER_32
		do
			create current_object
			x := (- 1)
			abs_result := current_object.abs (x)
		end

end
