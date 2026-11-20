class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_QS_STACK_1
		do
				test_QS_QUEUE_1_make_1
				test_QS_QUEUE_1_is_contain_1
				test_QS_QUEUE_1_is_contain_2
				test_QS_QUEUE_1_is_contain_3
				test_QS_QUEUE_1_is_contain_4
				test_QS_QUEUE_1_is_contain_5
				test_QS_QUEUE_1_is_contain_6
				test_QS_QUEUE_1_is_contain_7
				test_QS_QUEUE_1_is_contain_8
				test_QS_QUEUE_1_is_contain_9
				test_QS_QUEUE_1_search_1
				test_QS_QUEUE_1_search_2
				test_QS_QUEUE_1_search_3
				test_QS_QUEUE_1_search_4
				test_QS_QUEUE_1_search_5
				test_QS_QUEUE_1_search_6
				test_QS_QUEUE_1_search_7
				test_QS_QUEUE_1_is_empty_1
				test_QS_QUEUE_1_is_full_1
				test_QS_QUEUE_1_is_full_2
				test_QS_QUEUE_1_size_1
				test_QS_QUEUE_1_get_front_1
				test_QS_QUEUE_1_get_rear_1
				test_QS_QUEUE_1_get_elem_1
				test_QS_STACK_1_get_top_1
				test_QS_STACK_1_is_empty_1
				test_QS_STACK_1_get_elem_1
				test_QS_STACK_1_search_1
				test_QS_STACK_1_search_2
				test_QS_STACK_1_search_3
				test_QS_STACK_1_search_4
				test_QS_STACK_1_search_5
				test_QS_STACK_1_search_6
				test_QS_STACK_1_search_7
				test_QS_STACK_1_is_contain_1
				test_QS_STACK_1_is_contain_2
				test_QS_STACK_1_is_contain_3
				test_QS_STACK_1_is_contain_4
				test_QS_STACK_1_is_contain_5
				test_QS_STACK_1_is_contain_6
				test_QS_STACK_1_size_1
		end

	test_QS_QUEUE_1_make_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 0)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			current_object.make
		end

	test_QS_QUEUE_1_is_contain_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, (- 2147483548))
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147483439)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_2
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28567)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481682)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_3
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 2)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_4
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28568)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_5
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_6
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28568)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_7
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28568)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_8
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28568)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_is_contain_9
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 28568)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147481682), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147481681)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_QUEUE_1_search_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, (- 2147483548))
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147482760)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_2
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147475152), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147475153)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_3
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147482759), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147482760)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_4
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147475153), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147475154)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_5
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147482759), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147482760)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_6
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147475152), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147475153)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_search_7
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 3045)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty
			current_object_queue.force ((- 2147475155), 1)

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			key := (- 2147475154)
			search_result := current_object.search (key)
		end

	test_QS_QUEUE_1_is_empty_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			is_empty_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 0)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			is_empty_result := current_object.is_empty
		end

	test_QS_QUEUE_1_is_full_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			is_full_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 101)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			is_full_result := current_object.is_full
		end

	test_QS_QUEUE_1_is_full_2
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			is_full_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 102)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			is_full_result := current_object.is_full
		end

	test_QS_QUEUE_1_size_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			size_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 0)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			size_result := current_object.size
		end

	test_QS_QUEUE_1_get_front_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			get_front_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 0)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			get_front_result := current_object.get_front
		end

	test_QS_QUEUE_1_get_rear_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			get_rear_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 0)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			get_rear_result := current_object.get_rear
		end

	test_QS_QUEUE_1_get_elem_1
		local 
			current_object: QS_QUEUE_1
			current_object_queue: SIMPLE_ARRAY [INTEGER_32]
			i: INTEGER_32
			get_elem_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("front", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("rear", current_object, 102)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			create current_object_queue.make_empty

			{P_INTERNAL}.set_reference_field_ ("queue", current_object, current_object_queue)
			i := 101
			get_elem_result := current_object.get_elem (i)
		end

	test_QS_STACK_1_get_top_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			get_top_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 0)
			get_top_result := current_object.get_top
		end

	test_QS_STACK_1_is_empty_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			is_empty_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 0)
			is_empty_result := current_object.is_empty
		end

	test_QS_STACK_1_get_elem_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			i: INTEGER_32
			get_elem_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 101)
			i := 101
			get_elem_result := current_object.get_elem (i)
		end

	test_QS_STACK_1_search_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, (- 2))
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_2
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, (- 1))
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_3
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147454180), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_4
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147454180), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_5
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147454180), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_6
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147454180), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_search_7
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			search_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147483438), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147483439)
			search_result := current_object.search (key)
		end

	test_QS_STACK_1_is_contain_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, (- 2147483548))
			key := (- 2147483439)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_is_contain_2
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force ((- 2147478635), 5)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 5)
			key := (- 2147478634)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_is_contain_3
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force (0, 3)
			current_object_arr.force (0, 4)
			current_object_arr.force (0, 5)
			current_object_arr.force ((- 2147478635), 6)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 6)
			key := (- 2147478636)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_is_contain_4
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 1)
			key := 0
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_is_contain_5
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 1)
			key := 0
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_is_contain_6
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			key: INTEGER_32
			is_contain_result: BOOLEAN
		do
			create current_object.make
			create current_object_arr.make_empty
			current_object_arr.force (0, 1)
			current_object_arr.force (0, 2)
			current_object_arr.force ((- 2147478635), 3)

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 3)
			key := (- 2147478634)
			is_contain_result := current_object.is_contain (key)
		end

	test_QS_STACK_1_size_1
		local 
			current_object: QS_STACK_1
			current_object_arr: SIMPLE_ARRAY [INTEGER_32]
			size_result: INTEGER_32
		do
			create current_object.make
			create current_object_arr.make_empty

			{P_INTERNAL}.set_reference_field_ ("arr", current_object, current_object_arr)
			{P_INTERNAL}.set_boolean_field_ ("exception_is_raised", current_object, false)
			{P_INTERNAL}.set_integer_32_field_ ("top", current_object, 0)
			size_result := current_object.size
		end

end
