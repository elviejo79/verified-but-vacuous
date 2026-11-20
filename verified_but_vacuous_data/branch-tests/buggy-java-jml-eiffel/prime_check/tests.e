class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_PRIME_CHECK_1
		do
				test_PRIME_CHECK_1_div_1
				test_PRIME_CHECK_1_is_prime_1
				test_PRIME_CHECK_1_is_prime_2
				test_PRIME_CHECK_1_is_prime_3
				test_PRIME_CHECK_1_is_prime_4
		end

	test_PRIME_CHECK_1_div_1
		local 
			current_object: PRIME_CHECK_1
			n: INTEGER_32
			d: INTEGER_32
			div_result: INTEGER_32
		do
			create current_object
			n := (- 2147468317)
			d := (- 1)
			div_result := current_object.div (n, d)
		end

	test_PRIME_CHECK_1_is_prime_1
		local 
			current_object: PRIME_CHECK_1
			a: INTEGER_32
			is_prime_result: BOOLEAN
		do
			create current_object
			a := 4
			is_prime_result := current_object.is_prime (a)
		end

	test_PRIME_CHECK_1_is_prime_2
		local 
			current_object: PRIME_CHECK_1
			a: INTEGER_32
			is_prime_result: BOOLEAN
		do
			create current_object
			a := 5
			is_prime_result := current_object.is_prime (a)
		end

	test_PRIME_CHECK_1_is_prime_3
		local 
			current_object: PRIME_CHECK_1
			a: INTEGER_32
			is_prime_result: BOOLEAN
		do
			create current_object
			a := 15
			is_prime_result := current_object.is_prime (a)
		end

	test_PRIME_CHECK_1_is_prime_4
		local 
			current_object: PRIME_CHECK_1
			a: INTEGER_32
			is_prime_result: BOOLEAN
		do
			create current_object
			a := 15
			is_prime_result := current_object.is_prime (a)
		end

end
