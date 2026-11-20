class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_STR_PALINDROME_1
		do
				test_STR_P_STRING_1_make_empty_1
				test_STR_P_STRING_1_make_empty_2
				test_STR_P_STRING_1_make_from_sequence_1
				test_STR_P_STRING_1_make_from_sequence_2
				test_STR_P_STRING_1_char_extended_1
				test_STR_P_STRING_1_count_1
				test_STR_P_STRING_1_item_1
				test_STR_PALINDROME_1_make_1
				test_STR_PALINDROME_1_make_2
				test_STR_PALINDROME_1_is_palindrome_1
				test_STR_PALINDROME_1_is_palindrome_2
				test_STR_PALINDROME_1_is_palindrome_3
				test_STR_PALINDROME_1_is_palindrome_4
				test_STR_PALINDROME_1_is_palindrome_5
		end

	test_STR_P_STRING_1_make_empty_1
		local 
			current_object: STR_P_STRING_1
		do
			create current_object.make_empty
			current_object.make_empty
		end

	test_STR_P_STRING_1_make_empty_2
		local 
			current_object: STR_P_STRING_1
		do
			create current_object.make_empty
			current_object.make_empty
		end

	test_STR_P_STRING_1_make_from_sequence_1
		local 
			current_object: STR_P_STRING_1
			s: MML_SEQUENCE [CHARACTER_8]
			s_array: 
			s_array_area: 
		do
			create current_object.make_empty
			create s.default_create
			create s_array.make_empty
			{P_INTERNAL}.set_boolean_field_ ("object_comparison", s_array, false)
			create s_array_area.make_empty (0)
			{P_INTERNAL}.set_reference_field_ ("area", s_array, s_array_area)
			{P_INTERNAL}.set_integer_32_field_ ("lower", s_array, 0)
			{P_INTERNAL}.set_integer_32_field_ ("upper", s_array, 0)
			{P_INTERNAL}.set_reference_field_ ("array", s, s_array)
			current_object.make_from_sequence (s)
		end

	test_STR_P_STRING_1_make_from_sequence_2
		local 
			current_object: STR_P_STRING_1
			s: MML_SEQUENCE [CHARACTER_8]
			s_array: 
			s_array_area: 
		do
			create current_object.make_empty
			create s.default_create
			create s_array.make_empty
			{P_INTERNAL}.set_boolean_field_ ("object_comparison", s_array, false)
			create s_array_area.make_empty (0)
			{P_INTERNAL}.set_reference_field_ ("area", s_array, s_array_area)
			{P_INTERNAL}.set_integer_32_field_ ("lower", s_array, 0)
			{P_INTERNAL}.set_integer_32_field_ ("upper", s_array, 0)
			{P_INTERNAL}.set_reference_field_ ("array", s, s_array)
			current_object.make_from_sequence (s)
		end

	test_STR_P_STRING_1_char_extended_1
		local 
			current_object: STR_P_STRING_1
			c: CHARACTER_8
			char_extended_result: STR_P_STRING_1
		do
			create current_object.make_empty
			c := 100
			char_extended_result := current_object.char_extended (c)
		end

	test_STR_P_STRING_1_count_1
		local 
			current_object: STR_P_STRING_1
			count_result: INTEGER_32
		do
			create current_object.make_empty
			count_result := current_object.count
		end

	test_STR_P_STRING_1_item_1
		local 
			current_object: STR_P_STRING_1
			i: INTEGER_32
			item_result: CHARACTER_8
		do
			create current_object.make_empty
			i := 5
			item_result := current_object.item (i)
		end

	test_STR_PALINDROME_1_make_1
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
		do
			create current_object.make
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			current_object.make
		end

	test_STR_PALINDROME_1_make_2
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
		do
			create current_object.make
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			current_object.make
		end

	test_STR_PALINDROME_1_is_palindrome_1
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
			str: STR_P_STRING_1
			is_palindrome_result: BOOLEAN
		do
			create current_object.make
			create str.make_empty
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			is_palindrome_result := current_object.is_palindrome (str)
		end

	test_STR_PALINDROME_1_is_palindrome_2
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
			str: STR_P_STRING_1
			is_palindrome_result: BOOLEAN
		do
			create current_object.make
			create str.make_empty
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			is_palindrome_result := current_object.is_palindrome (str)
		end

	test_STR_PALINDROME_1_is_palindrome_3
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
			str: STR_P_STRING_1
			is_palindrome_result: BOOLEAN
		do
			create current_object.make
			create str.make_empty
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			is_palindrome_result := current_object.is_palindrome (str)
		end

	test_STR_PALINDROME_1_is_palindrome_4
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
			str: STR_P_STRING_1
			is_palindrome_result: BOOLEAN
		do
			create current_object.make
			create str.make_empty
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			is_palindrome_result := current_object.is_palindrome (str)
		end

	test_STR_PALINDROME_1_is_palindrome_5
		local 
			current_object: STR_PALINDROME_1
			current_object_reverse: STR_P_STRING_1
			str: STR_P_STRING_1
			is_palindrome_result: BOOLEAN
		do
			create current_object.make
			create str.make_empty
			create current_object_reverse.make_empty
			{P_INTERNAL}.set_reference_field_ ("reverse", current_object, current_object_reverse)
			is_palindrome_result := current_object.is_palindrome (str)
		end

end
