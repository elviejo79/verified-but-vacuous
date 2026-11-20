class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FIND_IN_ARRAY_1
		do
				test_FIND_IN_ARRAY_1_make_1
				test_FIND_IN_ARRAY_1_make_key_1
				test_FIND_IN_ARRAY_1_set_key_1
				test_FIND_IN_ARRAY_1_get_key_1
				test_FIND_IN_ARRAY_1_get_arr_1
				test_FIND_IN_ARRAY_1_size_1
				test_FIND_IN_ARRAY_1_find_last_1
				test_FIND_IN_ARRAY_1_find_last_2
				test_FIND_IN_ARRAY_1_find_last_3
				test_FIND_IN_ARRAY_1_find_last_4
				test_FIND_IN_ARRAY_1_find_last_5
				test_FIND_IN_ARRAY_1_find_first_1
				test_FIND_IN_ARRAY_1_find_first_2
				test_FIND_IN_ARRAY_1_find_first_3
				test_FIND_IN_ARRAY_1_find_first_4
				test_FIND_IN_ARRAY_1_find_first_5
				test_FIND_IN_ARRAY_1_find_first_6
				test_FIND_IN_ARRAY_1_find_first_7
				test_FIND_IN_ARRAY_1_find_first_8
				test_FIND_IN_ARRAY_1_find_first_9
				test_FIND_IN_ARRAY_1_is_more_than_one_key_1
		end

	test_FIND_IN_ARRAY_1_make_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			input_arr: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object.make (Void)
			create input_arr.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			input_arr.force (0, 1)
			input_arr.force (0, 2)

			current_object.make (input_arr)
		end

	test_FIND_IN_ARRAY_1_make_key_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			input_arr: SIMPLE_ARRAY [INTEGER_32]
			a_key: INTEGER_32
		do
			create current_object.make (Void)
			create input_arr.make_empty
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			input_arr.force (0, 1)

			a_key := (- 2147468317)
			current_object.make_key (input_arr, a_key)
		end

	test_FIND_IN_ARRAY_1_set_key_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			a_key: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			a_key := (- 2147483548)
			current_object.set_key (a_key)
		end

	test_FIND_IN_ARRAY_1_get_key_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			get_key_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			get_key_result := current_object.get_key
		end

	test_FIND_IN_ARRAY_1_get_arr_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			i: INTEGER_32
			get_arr_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			i := 5
			get_arr_result := current_object.get_arr (i)
		end

	test_FIND_IN_ARRAY_1_size_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			size_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			size_result := current_object.size
		end

	test_FIND_IN_ARRAY_1_find_last_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_last_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_last_result := current_object.find_last
		end

	test_FIND_IN_ARRAY_1_find_last_2
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_last_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147471545))
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force (0, 6)
			current_object_arr.force ((- 2147471544), 7)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_last_result := current_object.find_last
		end

	test_FIND_IN_ARRAY_1_find_last_3
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_last_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147471545))
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force (0, 6)
			current_object_arr.force ((- 2147471544), 7)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_last_result := current_object.find_last
		end

	test_FIND_IN_ARRAY_1_find_last_4
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_last_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147471545))
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force (0, 6)
			current_object_arr.force ((- 2147471544), 7)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_last_result := current_object.find_last
		end

	test_FIND_IN_ARRAY_1_find_last_5
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_last_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147471545))
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force (0, 6)
			current_object_arr.force ((- 2147471544), 7)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_last_result := current_object.find_last
		end

	test_FIND_IN_ARRAY_1_find_first_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_2
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_3
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)
			current_object_arr.force ((- 2147463899), 3)
			current_object_arr.force ((- 2147463899), 4)
			current_object_arr.force ((- 2147463899), 5)
			current_object_arr.force ((- 2147463899), 6)
			current_object_arr.force ((- 2147463899), 7)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_4
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)
			current_object_arr.force ((- 2147463899), 3)
			current_object_arr.force ((- 2147463899), 4)
			current_object_arr.force ((- 2147463899), 5)
			current_object_arr.force ((- 2147463899), 6)
			current_object_arr.force ((- 2147463899), 7)
			current_object_arr.force ((- 2147463899), 8)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_5
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)
			current_object_arr.force ((- 2147463899), 3)
			current_object_arr.force ((- 2147463899), 4)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_6
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_7
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)
			current_object_arr.force ((- 2147463899), 3)
			current_object_arr.force ((- 2147463899), 4)
			current_object_arr.force ((- 2147463899), 5)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_8
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_find_first_9
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			find_first_result: INTEGER_32
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, (- 2147463898))
			create current_object_arr.make_empty
			current_object_arr.force ((- 2147463899), 1)
			current_object_arr.force ((- 2147463899), 2)
			current_object_arr.force ((- 2147463899), 3)
			current_object_arr.force ((- 2147463899), 4)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			find_first_result := current_object.find_first
		end

	test_FIND_IN_ARRAY_1_is_more_than_one_key_1
		local 
			current_object: FIND_IN_ARRAY_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			is_more_than_one_key_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_integer_32_field_ ("key", current_object, 0)
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			is_more_than_one_key_result := current_object.is_more_than_one_key
		end

end
