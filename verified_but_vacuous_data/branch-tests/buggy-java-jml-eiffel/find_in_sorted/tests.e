class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FIND_IN_SORTED_1
		do
				test_FIND_IN_SORTED_1_binary_search_1
				test_FIND_IN_SORTED_1_binary_search_2
				test_FIND_IN_SORTED_1_binary_search_3
				test_FIND_IN_SORTED_1_binary_search_4
				test_FIND_IN_SORTED_1_find_in_sorted_1
		end

	test_FIND_IN_SORTED_1_binary_search_1
		local 
			current_object: FIND_IN_SORTED_1
			a_arr: SIMPLE_ARRAY [INTEGER_32]
			a_x: INTEGER_32
			a_start: INTEGER_32
			a_end: INTEGER_32
			binary_search_result: INTEGER_32
		do
			create current_object
			create a_arr.make_empty

			a_x := (- 2147468317)
			a_start := 1
			a_end := 1
			binary_search_result := current_object.binary_search (a_arr, a_x, a_start, a_end)
		end

	test_FIND_IN_SORTED_1_binary_search_2
		local 
			current_object: FIND_IN_SORTED_1
			a_arr: SIMPLE_ARRAY [INTEGER_32]
			a_x: INTEGER_32
			a_start: INTEGER_32
			a_end: INTEGER_32
			binary_search_result: INTEGER_32
		do
			create current_object
			create a_arr.make_empty
			a_arr.force (0, 1)
			a_arr.force (0, 2)
			a_arr.force (0, 3)
			a_arr.force (0, 4)
			a_arr.force ((- 2147483647), 5)

			a_x := (- 2147483648)
			a_start := 4
			a_end := 6
			binary_search_result := current_object.binary_search (a_arr, a_x, a_start, a_end)
		end

	test_FIND_IN_SORTED_1_binary_search_3
		local 
			current_object: FIND_IN_SORTED_1
			a_arr: SIMPLE_ARRAY [INTEGER_32]
			a_x: INTEGER_32
			a_start: INTEGER_32
			a_end: INTEGER_32
			binary_search_result: INTEGER_32
		do
			create current_object
			create a_arr.make_empty
			a_arr.force (0, 1)
			a_arr.force ((- 2147473232), 2)

			a_x := (- 2147473231)
			a_start := 1
			a_end := 3
			binary_search_result := current_object.binary_search (a_arr, a_x, a_start, a_end)
		end

	test_FIND_IN_SORTED_1_binary_search_4
		local 
			current_object: FIND_IN_SORTED_1
			a_arr: SIMPLE_ARRAY [INTEGER_32]
			a_x: INTEGER_32
			a_start: INTEGER_32
			a_end: INTEGER_32
			binary_search_result: INTEGER_32
		do
			create current_object
			create a_arr.make_empty
			a_arr.force (0, 1)
			a_arr.force ((- 2147473232), 2)

			a_x := (- 2147473232)
			a_start := 1
			a_end := 3
			binary_search_result := current_object.binary_search (a_arr, a_x, a_start, a_end)
		end

	test_FIND_IN_SORTED_1_find_in_sorted_1
		local 
			current_object: FIND_IN_SORTED_1
			a_arr: SIMPLE_ARRAY [INTEGER_32]
			a_x: INTEGER_32
			find_in_sorted_result: INTEGER_32
		do
			create current_object
			create a_arr.make_empty
			a_arr.force (0, 1)

			a_x := (- 2147468317)
			find_in_sorted_result := current_object.find_in_sorted (a_arr, a_x)
		end

end
