class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_MIN_2_2
		do
				test_MAPLE_RECURSIVE_MIN_2_2_sum_1
				test_MAPLE_RECURSIVE_MIN_2_2_sum_2
		end

	test_MAPLE_RECURSIVE_MIN_2_2_sum_1
		local 
			current_object: MAPLE_RECURSIVE_MIN_2_2
			a_x: INTEGER_32
			a_y: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147468217)
			a_y := (- 2147468216)
			sum_result := current_object.sum (a_x, a_y)
		end

	test_MAPLE_RECURSIVE_MIN_2_2_sum_2
		local 
			current_object: MAPLE_RECURSIVE_MIN_2_2
			a_x: INTEGER_32
			a_y: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147468217)
			a_y := (- 2147483548)
			sum_result := current_object.sum (a_x, a_y)
		end

end
