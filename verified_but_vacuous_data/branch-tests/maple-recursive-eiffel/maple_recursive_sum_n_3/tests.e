class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_SUM_N_3
		do
				test_MAPLE_RECURSIVE_SUM_N_3_sum_1
				test_MAPLE_RECURSIVE_SUM_N_3_sum_2
		end

	test_MAPLE_RECURSIVE_SUM_N_3_sum_1
		local 
			current_object: MAPLE_RECURSIVE_SUM_N_3
			a_n: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_n := 0
			sum_result := current_object.sum (a_n)
		end

	test_MAPLE_RECURSIVE_SUM_N_3_sum_2
		local 
			current_object: MAPLE_RECURSIVE_SUM_N_3
			a_n: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			a_n := 1
			sum_result := current_object.sum (a_n)
		end

end
