class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_PRIME_NUMBERS_1
		do
				test_PRIME_NUMBERS_1_make_1
				test_PRIME_NUMBERS_1_div_1
		end

	test_PRIME_NUMBERS_1_make_1
		local 
			current_object: PRIME_NUMBERS_1
			current_object_prime_array: SIMPLE_ARRAY [INTEGER_32]
			a_n: INTEGER_32
		do
			create current_object.make (0)
			create current_object_prime_array.make_empty

			{P_INTERNAL}.set_reference_field_ ("prime_array", current_object, current_object_prime_array)
			a_n := 41
			current_object.make (a_n)
		end

	test_PRIME_NUMBERS_1_div_1
		local 
			current_object: PRIME_NUMBERS_1
			current_object_prime_array: SIMPLE_ARRAY [INTEGER_32]
			a_n: INTEGER_32
			a_d: INTEGER_32
			div_result: BOOLEAN
		do
			create current_object.make (0)
			create current_object_prime_array.make_empty

			{P_INTERNAL}.set_reference_field_ ("prime_array", current_object, current_object_prime_array)
			a_n := 43
			a_d := 18469
			div_result := current_object.div (a_n, a_d)
		end

end
