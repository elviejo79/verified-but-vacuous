class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_COPY_ARRAY_1
		do
				test_COPY_ARRAY_1_copy_array_1
				test_COPY_ARRAY_1_copy_array_2
				test_COPY_ARRAY_1_copy_array_3
				test_COPY_ARRAY_1_copy_array_4
				test_COPY_ARRAY_1_copy_array_5
				test_COPY_ARRAY_1_copy_array_6
				test_COPY_ARRAY_1_copy_array_7
				test_COPY_ARRAY_1_copy_array_8
				test_COPY_ARRAY_1_copy_array_9
		end

	test_COPY_ARRAY_1_copy_array_1
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force ((- 2147475424), 2)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)

			a_begin := 2
			a_end := 3
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_2
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force (0, 2)
			a_arr_1.force (0, 3)
			a_arr_1.force ((- 2147475424), 4)
			a_arr_1.force ((- 2147475424), 5)
			a_arr_1.force ((- 2147475424), 6)
			a_arr_1.force ((- 2147475424), 7)
			a_arr_1.force ((- 2147475424), 8)

			a_arr_2 := a_arr_1
			a_begin := 4
			a_end := 7
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_3
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force (0, 2)
			a_arr_1.force ((- 2147475424), 3)
			a_arr_1.force ((- 2147475424), 4)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)
			a_arr_2.force (0, 4)
			a_arr_2.force (0, 5)

			a_begin := 3
			a_end := 5
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_4
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force ((- 2147475424), 1)
			a_arr_1.force ((- 2147475424), 2)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)

			a_begin := 1
			a_end := 3
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_5
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force (0, 2)
			a_arr_1.force ((- 2147475424), 3)
			a_arr_1.force ((- 2147475424), 4)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)
			a_arr_2.force (0, 4)

			a_begin := 3
			a_end := 5
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_6
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force (0, 2)
			a_arr_1.force ((- 2147475424), 3)
			a_arr_1.force ((- 2147475424), 4)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)
			a_arr_2.force (0, 4)
			a_arr_2.force (0, 5)
			a_arr_2.force (0, 6)

			a_begin := 3
			a_end := 5
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_7
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force (0, 2)
			a_arr_1.force ((- 2147475424), 3)
			a_arr_1.force ((- 2147475424), 4)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)
			a_arr_2.force (0, 4)

			a_begin := 3
			a_end := 5
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_8
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force ((- 2147475424), 1)
			a_arr_1.force ((- 2147475424), 2)
			a_arr_1.force ((- 2147475424), 3)
			a_arr_1.force ((- 2147475424), 4)
			a_arr_1.force ((- 2147475424), 5)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)
			a_arr_2.force (0, 4)
			a_arr_2.force (0, 5)

			a_begin := 1
			a_end := 4
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

	test_COPY_ARRAY_1_copy_array_9
		local 
			current_object: COPY_ARRAY_1
			a_arr_1: SIMPLE_ARRAY [INTEGER_32]
			a_arr_2: SIMPLE_ARRAY [INTEGER_32]
			a_begin: INTEGER_32
			a_end: INTEGER_32
		do
			create current_object
			create a_arr_1.make_empty
			create a_arr_2.make_empty
			a_arr_1.force (0, 1)
			a_arr_1.force ((- 2147475424), 2)
			a_arr_1.force ((- 2147475424), 3)

			a_arr_2.force (0, 1)
			a_arr_2.force (0, 2)
			a_arr_2.force (0, 3)

			a_begin := 2
			a_end := 4
			current_object.copy_array (a_arr_1, a_arr_2, a_begin, a_end)
		end

end
