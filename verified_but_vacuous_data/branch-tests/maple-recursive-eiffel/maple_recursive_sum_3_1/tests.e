class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_SUM_3_1
		do
				test_MAPLE_RECURSIVE_SUM_3_1_sum_1
		end

	test_MAPLE_RECURSIVE_SUM_3_1_sum_1
		local 
			current_object: MAPLE_RECURSIVE_SUM_3_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_x := (- 2147483548)
			a_y := (- 2147468317)
			a_z := (- 2147483439)
			sum_result := current_object.sum (a_x, a_y, a_z)
		end

end
