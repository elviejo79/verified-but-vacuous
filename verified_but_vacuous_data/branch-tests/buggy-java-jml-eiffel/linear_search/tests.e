class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_LINEAR_SEARCH_1
		do
				test_LINEAR_SEARCH_1_linear_search_1
				test_LINEAR_SEARCH_1_linear_search_2
				test_LINEAR_SEARCH_1_linear_search_3
				test_LINEAR_SEARCH_1_linear_search_4
				test_LINEAR_SEARCH_1_linear_search_5
				test_LINEAR_SEARCH_1_linear_search_6
				test_LINEAR_SEARCH_1_linear_search_7
				test_LINEAR_SEARCH_1_linear_search_8
				test_LINEAR_SEARCH_1_linear_search_9
				test_LINEAR_SEARCH_1_linear_search_10
				test_LINEAR_SEARCH_1_linear_search_11
				test_LINEAR_SEARCH_1_linear_search_12
				test_LINEAR_SEARCH_1_linear_search_13
		end

	test_LINEAR_SEARCH_1_linear_search_1
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147474213)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_2
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452531)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_3
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147467442)
			array.force ((- 2147467443), 1)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_4
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_5
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_6
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_7
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147467442)
			array.force ((- 2147467443), 1)
			array.force ((- 2147467443), 2)
			array.force ((- 2147467443), 3)
			array.force ((- 2147467443), 4)
			array.force ((- 2147467443), 5)
			array.force ((- 2147467443), 6)
			array.force ((- 2147467443), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_8
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_9
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_10
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_11
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_12
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

	test_LINEAR_SEARCH_1_linear_search_13
		local 
			current_object: LINEAR_SEARCH_1
			search: INTEGER_32
			array: SIMPLE_ARRAY [INTEGER_32]
			linear_search_result: INTEGER_32
		do
			create current_object
			create array.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("location", current_object, 0)
			search := (- 2147452530)
			array.force ((- 2147452531), 1)
			array.force ((- 2147452531), 2)
			array.force ((- 2147452531), 3)
			array.force ((- 2147452531), 4)
			array.force ((- 2147452531), 5)
			array.force ((- 2147452531), 6)
			array.force ((- 2147452531), 7)

			linear_search_result := current_object.linear_search (search, array)
		end

end
