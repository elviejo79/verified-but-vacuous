class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_FIBONACCI_TRANSLATION_1
		do
				test_FIBONACCI_TRANSLATION_1_make_1
				test_FIBONACCI_TRANSLATION_1_make_2
				test_FIBONACCI_TRANSLATION_1_get_fib_1
				test_FIBONACCI_TRANSLATION_1_fib_compute_1
		end

	test_FIBONACCI_TRANSLATION_1_make_1
		local 
			current_object: FIBONACCI_TRANSLATION_1
			current_object_fib: ?SIMPLE_ARRAY [INTEGER_32]
			a_size: INTEGER_32
		do
			create current_object.default_create
			create current_object_fib.make_empty
			{P_INTERNAL}.set_reference_field_ ("fib", current_object, current_object_fib)
			a_size := 93
			current_object.make (a_size)
		end

	test_FIBONACCI_TRANSLATION_1_make_2
		local 
			current_object: FIBONACCI_TRANSLATION_1
			current_object_fib: ?SIMPLE_ARRAY [INTEGER_32]
			a_size: INTEGER_32
		do
			create current_object.default_create
			create current_object_fib.make_empty
			{P_INTERNAL}.set_reference_field_ ("fib", current_object, current_object_fib)
			a_size := 94
			current_object.make (a_size)
		end

	test_FIBONACCI_TRANSLATION_1_get_fib_1
		local 
			current_object: FIBONACCI_TRANSLATION_1
			current_object_fib: ?SIMPLE_ARRAY [INTEGER_32]
			a_index: INTEGER_32
			get_fib_result: INTEGER_32
		do
			create current_object.default_create
			create current_object_fib.make_empty
			{P_INTERNAL}.set_reference_field_ ("fib", current_object, current_object_fib)
			a_index := 5
			get_fib_result := current_object.get_fib (a_index)
		end

	test_FIBONACCI_TRANSLATION_1_fib_compute_1
		local 
			current_object: FIBONACCI_TRANSLATION_1
			current_object_fib: ?SIMPLE_ARRAY [INTEGER_32]
		do
			create current_object.default_create
			create current_object_fib.make_empty
			{P_INTERNAL}.set_reference_field_ ("fib", current_object, current_object_fib)
			current_object.fib_compute
		end

end
