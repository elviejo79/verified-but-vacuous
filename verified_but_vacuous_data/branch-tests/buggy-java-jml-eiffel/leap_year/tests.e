class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_LEAP_YEAR_1
		do
				test_LEAP_YEAR_1_is_leap_year_1
				test_LEAP_YEAR_1_is_leap_year_2
				test_LEAP_YEAR_1_is_leap_year_3
				test_LEAP_YEAR_1_is_leap_year_4
		end

	test_LEAP_YEAR_1_is_leap_year_1
		local 
			current_object: LEAP_YEAR_1
			year: INTEGER_32
			is_leap_year_result: BOOLEAN
		do
			create current_object
			year := 400
			is_leap_year_result := current_object.is_leap_year (year)
		end

	test_LEAP_YEAR_1_is_leap_year_2
		local 
			current_object: LEAP_YEAR_1
			year: INTEGER_32
			is_leap_year_result: BOOLEAN
		do
			create current_object
			year := 100
			is_leap_year_result := current_object.is_leap_year (year)
		end

	test_LEAP_YEAR_1_is_leap_year_3
		local 
			current_object: LEAP_YEAR_1
			year: INTEGER_32
			is_leap_year_result: BOOLEAN
		do
			create current_object
			year := 60
			is_leap_year_result := current_object.is_leap_year (year)
		end

	test_LEAP_YEAR_1_is_leap_year_4
		local 
			current_object: LEAP_YEAR_1
			year: INTEGER_32
			is_leap_year_result: BOOLEAN
		do
			create current_object
			year := 3
			is_leap_year_result := current_object.is_leap_year (year)
		end

end
