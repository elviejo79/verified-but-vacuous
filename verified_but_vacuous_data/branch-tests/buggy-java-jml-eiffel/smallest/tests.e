class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_SMALLEST_1
		do
				test_SMALLEST_1_smallest_1
				test_SMALLEST_1_smallest_2
				test_SMALLEST_1_smallest_3
				test_SMALLEST_1_smallest_4
		end

	test_SMALLEST_1_smallest_1
		local 
			current_object: SMALLEST_1
			a: SIMPLE_ARRAY [INTEGER_32]
			smallest_result: INTEGER_32
		do
			create current_object
			create a.make_empty

			smallest_result := current_object.smallest (a)
		end

	test_SMALLEST_1_smallest_2
		local 
			current_object: SMALLEST_1
			a: SIMPLE_ARRAY [INTEGER_32]
			smallest_result: INTEGER_32
		do
			create current_object
			create a.make_empty
			a.force (0, 1)

			smallest_result := current_object.smallest (a)
		end

	test_SMALLEST_1_smallest_3
		local 
			current_object: SMALLEST_1
			a: SIMPLE_ARRAY [INTEGER_32]
			smallest_result: INTEGER_32
		do
			create current_object
			create a.make_empty
			a.force (0, 1)
			a.force (0, 2)
			a.force (0, 3)

			smallest_result := current_object.smallest (a)
		end

	test_SMALLEST_1_smallest_4
		local 
			current_object: SMALLEST_1
			a: SIMPLE_ARRAY [INTEGER_32]
			smallest_result: INTEGER_32
		do
			create current_object
			create a.make_empty
			a.force (0, 1)
			a.force (0, 2)
			a.force (0, 3)

			smallest_result := current_object.smallest (a)
		end

end
