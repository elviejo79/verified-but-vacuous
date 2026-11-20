class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_BINARY_SEARCH_1
		do
				test_BINARY_SEARCH_1_binary_1
				test_BINARY_SEARCH_1_binary_2
				test_BINARY_SEARCH_1_binary_3
				test_BINARY_SEARCH_1_binary_4
				test_BINARY_SEARCH_1_binary_5
				test_BINARY_SEARCH_1_binary_6
				test_BINARY_SEARCH_1_binary_7
				test_BINARY_SEARCH_1_binary_8
				test_BINARY_SEARCH_1_binary_9
				test_BINARY_SEARCH_1_binary_10
				test_BINARY_SEARCH_1_binary_11
				test_BINARY_SEARCH_1_binary_12
		end

	test_BINARY_SEARCH_1_binary_1
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty

			key := (- 2147451021)
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_2
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (0, 4)

			key := 2147483647
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_3
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2147459101, 1)

			key := 2147459102
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_4
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2147459101, 1)

			key := (- 2147462391)
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_5
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (2147455883, 4)
			arr.force (2147455883, 5)
			arr.force (2147455883, 6)

			key := 2147455884
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_6
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (2147483283, 4)
			arr.force (2147483283, 5)
			arr.force (2147483283, 6)

			key := 2147483284
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_7
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (7, 4)
			arr.force (7, 5)
			arr.force (7, 6)

			key := 8
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_8
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (7, 4)
			arr.force (7, 5)
			arr.force (7, 6)

			key := 8
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_9
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (0, 1)
			arr.force (0, 2)
			arr.force (0, 3)
			arr.force (7, 4)
			arr.force (7, 5)
			arr.force (7, 6)

			key := 8
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_10
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2147476658, 1)

			key := 2147476658
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_11
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2147482124, 1)

			key := 2147482124
			binary_result := current_object.binary (arr, key)
		end

	test_BINARY_SEARCH_1_binary_12
		local 
			current_object: BINARY_SEARCH_1
			arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			binary_result: INTEGER_32
		do
			create current_object
			create arr.make_empty
			arr.force (2147459101, 1)

			key := 2147459101
			binary_result := current_object.binary (arr, key)
		end

end
