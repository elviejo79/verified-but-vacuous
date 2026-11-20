class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_MIN_3_1
		do
				test_MAPLE_RECURSIVE_MIN_3_1_sum_1
				test_MAPLE_RECURSIVE_MIN_3_1_sum_2
				test_MAPLE_RECURSIVE_MIN_3_1_sum_3
		end

	test_MAPLE_RECURSIVE_MIN_3_1_sum_1
		local 
			current_object: MAPLE_RECURSIVE_MIN_3_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147483548)
			a_y := (- 2147483547)
			a_z := (- 2147483546)
			sum_result := current_object.sum (a_x, a_y, a_z)
		end

	test_MAPLE_RECURSIVE_MIN_3_1_sum_2
		local 
			current_object: MAPLE_RECURSIVE_MIN_3_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147482759)
			a_y := (- 2147482760)
			a_z := (- 2147482759)
			sum_result := current_object.sum (a_x, a_y, a_z)
		end

	test_MAPLE_RECURSIVE_MIN_3_1_sum_3
		local 
			current_object: MAPLE_RECURSIVE_MIN_3_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147483439)
			a_y := (- 2147483438)
			a_z := (- 2147483439)
			sum_result := current_object.sum (a_x, a_y, a_z)
		end

end
