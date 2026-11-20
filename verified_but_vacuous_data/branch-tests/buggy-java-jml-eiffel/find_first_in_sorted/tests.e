class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FIND_FIRST_IN_SORTED_1
		do
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_1
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_2
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_3
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_4
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_5
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_6
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_7
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_8
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_9
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_10
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_11
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_12
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_13
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_14
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_15
				test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_16
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_1
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (7, 2)
			arr.force (7, 3)

			key := 7
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_2
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2, 1)

			key := 2
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_3
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (4, 1)
			arr.force (7, 2)
			arr.force (7, 3)

			key := 7
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_4
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (10, 1)

			key := 7
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_5
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)

			key := 5
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_6
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (10, 4)
			arr.force (10, 5)
			arr.force (10, 6)

			key := 0
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_7
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (4, 4)
			arr.force (9, 5)
			arr.force (9, 6)

			key := 8
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_8
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (1, 4)
			arr.force (8, 5)
			arr.force (8, 6)

			key := 8
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_9
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (6, 4)
			arr.force (10, 5)
			arr.force (10, 6)

			key := 9
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_10
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (3, 4)
			arr.force (9, 5)
			arr.force (9, 6)

			key := 10
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_11
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (2, 4)
			arr.force (10, 5)
			arr.force (10, 6)
			arr.force (10, 7)

			key := 10
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_12
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (6, 4)
			arr.force (10, 5)
			arr.force (10, 6)
			arr.force (10, 7)

			key := 8
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_13
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (5, 4)
			arr.force (10, 5)
			arr.force (10, 6)

			key := 10
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_14
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (1, 4)
			arr.force (8, 5)
			arr.force (8, 6)

			key := 2
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_15
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (5, 4)
			arr.force (10, 5)
			arr.force (10, 6)
			arr.force (10, 7)

			key := 8
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

	test_FIND_FIRST_IN_SORTED_1_find_first_in_sorted_16
		local 
			current_object: FIND_FIRST_IN_SORTED_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			find_first_in_sorted_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (6, 2)
			arr.force (6, 3)

			key := 5
			find_first_in_sorted_result := current_object.find_first_in_sorted (arr, key)
		end

end
