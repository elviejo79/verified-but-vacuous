class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FIND_FIRST_ZERO_1
		do
				test_FIND_FIRST_ZERO_1_find_first_zero_1
				test_FIND_FIRST_ZERO_1_find_first_zero_2
		end

	test_FIND_FIRST_ZERO_1_find_first_zero_1
		local 
			current_object: FIND_FIRST_ZERO_1
			x: SIMPLE_ARRAY [INTEGER_32]
			find_first_zero_result: INTEGER_32
		do
			create current_object
			create x.make_empty

			find_first_zero_result := current_object.find_first_zero (x)
		end

	test_FIND_FIRST_ZERO_1_find_first_zero_2
		local 
			current_object: FIND_FIRST_ZERO_1
			x: SIMPLE_ARRAY [INTEGER_32]
			find_first_zero_result: INTEGER_32
		do
			create current_object
			create x.make_empty
			x.force (0, 1)

			find_first_zero_result := current_object.find_first_zero (x)
		end

end
