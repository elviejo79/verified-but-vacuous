class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_CONSEQ_1
		do
				test_MAPLE_RECURSIVE_CONSEQ_1_sum_1
				test_MAPLE_RECURSIVE_CONSEQ_1_sum_2
		end

	test_MAPLE_RECURSIVE_CONSEQ_1_sum_1
		local 
			current_object: MAPLE_RECURSIVE_CONSEQ_1
			n: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			n := 0
			sum_result := current_object.sum (n)
		end

	test_MAPLE_RECURSIVE_CONSEQ_1_sum_2
		local 
			current_object: MAPLE_RECURSIVE_CONSEQ_1
			n: INTEGER_32
			sum_result: INTEGER_32
		do
			create current_object
			n := 1
			sum_result := current_object.sum (n)
		end

end
