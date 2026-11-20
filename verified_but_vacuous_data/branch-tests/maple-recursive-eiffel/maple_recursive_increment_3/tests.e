class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_INCREMENT_3
		do
				test_MAPLE_RECURSIVE_INCREMENT_3_increment_1
				test_MAPLE_RECURSIVE_INCREMENT_3_increment_2
		end

	test_MAPLE_RECURSIVE_INCREMENT_3_increment_1
		local 
			current_object: MAPLE_RECURSIVE_INCREMENT_3
			n: INTEGER_32
			increment_result: INTEGER_32
		do
			create current_object
			n := 0
			increment_result := current_object.increment (n)
		end

	test_MAPLE_RECURSIVE_INCREMENT_3_increment_2
		local 
			current_object: MAPLE_RECURSIVE_INCREMENT_3
			n: INTEGER_32
			increment_result: INTEGER_32
		do
			create current_object
			n := 15332
			increment_result := current_object.increment (n)
		end

end
