class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FACTORIAL_1
		do
				test_COMBINATION_PERMUTATION_1_fac_1
				test_COMBINATION_PERMUTATION_1_combination_1
				test_COMBINATION_PERMUTATION_1_permutation_1
				test_COMBINATION_PERMUTATION_1_select_either_1
				test_COMBINATION_PERMUTATION_1_select_either_2
				test_FACTORIAL_1_factorial_loop_1
				test_FACTORIAL_1_factorial_loop_2
				test_FACTORIAL_1_factorial_rec_1
				test_FACTORIAL_1_factorial_rec_2
		end

	test_COMBINATION_PERMUTATION_1_fac_1
		local 
			current_object: COMBINATION_PERMUTATION_1
			fac_result: FACTORIAL_1
		do
			create current_object
			fac_result := current_object.fac
		end

	test_COMBINATION_PERMUTATION_1_combination_1
		local 
			current_object: COMBINATION_PERMUTATION_1
			n: INTEGER_32
			r: INTEGER_32
			combination_result: INTEGER_64
		do
			create current_object
			n := 16
			r := 14
			combination_result := current_object.combination (n, r)
		end

	test_COMBINATION_PERMUTATION_1_permutation_1
		local 
			current_object: COMBINATION_PERMUTATION_1
			n: INTEGER_32
			r: INTEGER_32
			permutation_result: INTEGER_64
		do
			create current_object
			n := 16
			r := 14
			permutation_result := current_object.permutation (n, r)
		end

	test_COMBINATION_PERMUTATION_1_select_either_1
		local 
			current_object: COMBINATION_PERMUTATION_1
			n: INTEGER_32
			r: INTEGER_32
			flag: BOOLEAN
			select_either_result: INTEGER_64
		do
			create current_object
			n := 0
			r := 0
			flag := true
			select_either_result := current_object.select_either (n, r, flag)
		end

	test_COMBINATION_PERMUTATION_1_select_either_2
		local 
			current_object: COMBINATION_PERMUTATION_1
			n: INTEGER_32
			r: INTEGER_32
			flag: BOOLEAN
			select_either_result: INTEGER_64
		do
			create current_object
			n := 0
			r := 0
			flag := false
			select_either_result := current_object.select_either (n, r, flag)
		end

	test_FACTORIAL_1_factorial_loop_1
		local 
			current_object: FACTORIAL_1
			n: INTEGER_32
			factorial_loop_result: INTEGER_64
		do
			create current_object
			n := 1
			factorial_loop_result := current_object.factorial_loop (n)
		end

	test_FACTORIAL_1_factorial_loop_2
		local 
			current_object: FACTORIAL_1
			n: INTEGER_32
			factorial_loop_result: INTEGER_64
		do
			create current_object
			n := 3
			factorial_loop_result := current_object.factorial_loop (n)
		end

	test_FACTORIAL_1_factorial_rec_1
		local 
			current_object: FACTORIAL_1
			n: INTEGER_32
			factorial_rec_result: INTEGER_64
		do
			create current_object
			n := 0
			factorial_rec_result := current_object.factorial_rec (n)
		end

	test_FACTORIAL_1_factorial_rec_2
		local 
			current_object: FACTORIAL_1
			n: INTEGER_32
			factorial_rec_result: INTEGER_64
		do
			create current_object
			n := 2
			factorial_rec_result := current_object.factorial_rec (n)
		end

end
