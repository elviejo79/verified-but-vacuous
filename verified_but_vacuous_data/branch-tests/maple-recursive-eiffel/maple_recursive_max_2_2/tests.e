class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_MAX_2_2
		do
				test_MAPLE_RECURSIVE_MAX_2_2_max_1
				test_MAPLE_RECURSIVE_MAX_2_2_max_2
		end

	test_MAPLE_RECURSIVE_MAX_2_2_max_1
		local 
			current_object: MAPLE_RECURSIVE_MAX_2_2
			x: INTEGER_32
			y: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			x := (- 2147468316)
			y := (- 2147468317)
			max_result := current_object.max (x, y)
		end

	test_MAPLE_RECURSIVE_MAX_2_2_max_2
		local 
			current_object: MAPLE_RECURSIVE_MAX_2_2
			x: INTEGER_32
			y: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			x := (- 2147468316)
			y := (- 2147468316)
			max_result := current_object.max (x, y)
		end

end
