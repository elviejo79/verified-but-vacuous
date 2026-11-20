class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_JML_FACTORIAL_1
		do
				test_JML_FACTORIAL_1_factorial_1
				test_JML_FACTORIAL_1_factorial_2
				test_JML_FACTORIAL_1_factorial_3
				test_JML_FACTORIAL_1_factorial_4
				test_JML_FACTORIAL_1_factorial_5
				test_JML_FACTORIAL_1_factorial_6
				test_JML_FACTORIAL_1_spec_factorial_1
				test_JML_FACTORIAL_1_spec_factorial_2
				test_JML_FACTORIAL_1_spec_factorial_3
		end

	test_JML_FACTORIAL_1_factorial_1
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 1
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_factorial_2
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 0
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_factorial_3
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 1
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_factorial_4
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 1
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_factorial_5
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 12
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_factorial_6
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			factorial_result: INTEGER_32
		do
			create current_object
			a_n := 2
			factorial_result := current_object.factorial (a_n)
		end

	test_JML_FACTORIAL_1_spec_factorial_1
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			spec_factorial_result: INTEGER_32
		do
			create current_object
			a_n := 0
			spec_factorial_result := current_object.spec_factorial (a_n)
		end

	test_JML_FACTORIAL_1_spec_factorial_2
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			spec_factorial_result: INTEGER_32
		do
			create current_object
			a_n := 1
			spec_factorial_result := current_object.spec_factorial (a_n)
		end

	test_JML_FACTORIAL_1_spec_factorial_3
		local 
			current_object: JML_FACTORIAL_1
			a_n: INTEGER_32
			spec_factorial_result: INTEGER_32
		do
			create current_object
			a_n := 1
			spec_factorial_result := current_object.spec_factorial (a_n)
		end

end
