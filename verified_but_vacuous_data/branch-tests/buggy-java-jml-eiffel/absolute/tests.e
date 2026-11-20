class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_ABSOLUTE_1
		do
				test_ABSOLUTE_1_absolute_short_1
				test_ABSOLUTE_1_absolute_short_2
				test_ABSOLUTE_1_absolute_int_1
				test_ABSOLUTE_1_absolute_int_2
				test_ABSOLUTE_1_absolute_long_1
				test_ABSOLUTE_1_absolute_long_2
		end

	test_ABSOLUTE_1_absolute_short_1
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_16
			absolute_short_result: INTEGER_16
		do
			create current_object
			num := 100
			absolute_short_result := current_object.absolute_short (num)
		end

	test_ABSOLUTE_1_absolute_short_2
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_16
			absolute_short_result: INTEGER_16
		do
			create current_object
			num := (- 1)
			absolute_short_result := current_object.absolute_short (num)
		end

	test_ABSOLUTE_1_absolute_int_1
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_32
			absolute_int_result: INTEGER_32
		do
			create current_object
			num := 100
			absolute_int_result := current_object.absolute_int (num)
		end

	test_ABSOLUTE_1_absolute_int_2
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_32
			absolute_int_result: INTEGER_32
		do
			create current_object
			num := (- 1)
			absolute_int_result := current_object.absolute_int (num)
		end

	test_ABSOLUTE_1_absolute_long_1
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_64
			absolute_long_result: INTEGER_64
		do
			create current_object
			num := 100
			absolute_long_result := current_object.absolute_long (num)
		end

	test_ABSOLUTE_1_absolute_long_2
		local 
			current_object: ABSOLUTE_1
			num: INTEGER_64
			absolute_long_result: INTEGER_64
		do
			create current_object
			num := (- 1)
			absolute_long_result := current_object.absolute_long (num)
		end

end
