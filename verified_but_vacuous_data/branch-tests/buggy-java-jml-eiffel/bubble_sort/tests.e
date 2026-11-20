class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_SWAP_IN_ARRAY_1
		do
				test_BUBBLE_SORT_1_bubble_sort_1
				test_BUBBLE_SORT_1_bubble_sort_2
				test_BUBBLE_SORT_1_bubble_sort_3
				test_BUBBLE_SORT_1_bubble_sort_4
				test_BUBBLE_SORT_1_bubble_sort_5
				test_BUBBLE_SORT_1_bubble_sort_6
				test_BUBBLE_SORT_1_bubble_sort_7
				test_BUBBLE_SORT_1_bubble_sort_8
				test_BUBBLE_SORT_1_bubble_sort_9
				test_BUBBLE_SORT_1_bubble_sort_10
				test_BUBBLE_SORT_1_bubble_sort_11
				test_BUBBLE_SORT_1_bubble_sort_12
				test_BUBBLE_SORT_1_bubble_sort_13
				test_BUBBLE_SORT_1_bubble_sort_14
				test_BUBBLE_SORT_1_bubble_sort_15
				test_BUBBLE_SORT_1_bubble_sort_16
				test_BUBBLE_SORT_1_bubble_sort_17
				test_SWAP_IN_ARRAY_1_swap_1
		end

	test_BUBBLE_SORT_1_bubble_sort_1
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (0, 1)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_2
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18359, 1)
			a.force (18358, 2)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_3
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18359, 1)
			a.force (18358, 2)
			a.force (18358, 3)
			a.force (18358, 4)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_4
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18357, 1)
			a.force (18358, 2)
			a.force (18358, 3)
			a.force (18358, 4)
			a.force (18358, 5)
			a.force (18358, 6)
			a.force (18358, 7)
			a.force (18358, 8)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_5
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18359, 1)
			a.force (18358, 2)
			a.force (18358, 3)
			a.force (18358, 4)
			a.force (18358, 5)
			a.force (18358, 6)
			a.force (18358, 7)
			a.force (18358, 8)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_6
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18357, 1)
			a.force (18358, 2)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_7
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (18357, 1)
			a.force (18358, 2)
			a.force (18358, 3)
			a.force (18358, 4)
			a.force (18358, 5)
			a.force (18358, 6)
			a.force (18358, 7)
			a.force (18358, 8)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_8
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_9
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_10
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_11
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)
			a.force (29649, 4)
			a.force (29649, 5)
			a.force (29649, 6)
			a.force (29649, 7)
			a.force (29649, 8)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_12
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)
			a.force (29649, 4)
			a.force (29649, 5)
			a.force (29649, 6)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_13
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)
			a.force (29649, 4)
			a.force (29649, 5)
			a.force (29649, 6)
			a.force (29649, 7)
			a.force (29649, 8)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_14
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_15
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_16
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)
			a.force (29649, 4)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_BUBBLE_SORT_1_bubble_sort_17
		local 
			current_object: BUBBLE_SORT_1
			a: SIMPLE_ARRAY [INTEGER_32]
			bubble_sort_result: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create a.make_empty
			a.force (29648, 1)
			a.force (29649, 2)
			a.force (29649, 3)

			bubble_sort_result := current_object.bubble_sort (a)
		end

	test_SWAP_IN_ARRAY_1_swap_1
		local 
			current_object: SWAP_IN_ARRAY_1
			x: INTEGER_32
			y: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object
			create array.make_empty
			x := 8
			y := 4
			array.force (0, 1)
			array.force (0, 2)
			array.force (0, 3)
			array.force (0, 4)
			array.force (0, 5)
			array.force (0, 6)
			array.force (0, 7)
			array.force (0, 8)

			current_object.swap (x, y, array)
		end

end
