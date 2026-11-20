class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_ALPHABET_1
		do
				test_ALPHABET_1_make_1
				test_ALPHABET_1_is_vowel_1
				test_ALPHABET_1_is_alphabetic_1
				test_ALPHABET_1_is_uppercase_1
				test_ALPHABET_1_is_lowercase_1
				test_ALPHABET_1_is_digit_1
				test_ALPHABET_1_set_vowel_1
				test_ALPHABET_1_set_alphabetic_1
				test_ALPHABET_1_set_uppercase_1
				test_ALPHABET_1_set_lowercase_1
				test_ALPHABET_1_set_digit_1
				test_ALPHABET_1_get_alphabetic_set_1
				test_ALPHABET_1_get_uppercase_set_1
				test_ALPHABET_1_get_lowercase_set_1
				test_ALPHABET_1_get_vowel_set_1
				test_ALPHABET_1_get_digit_set_1
				test_ALPHABET_1_driver_1
		end

	test_ALPHABET_1_make_1
		local 
			current_object: ALPHABET_1
			a_c: CHARACTER_8
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, 0)
			a_c := 100
			current_object.make (a_c)
		end

	test_ALPHABET_1_is_vowel_1
		local 
			current_object: ALPHABET_1
			is_vowel_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			is_vowel_result := current_object.is_vowel
		end

	test_ALPHABET_1_is_alphabetic_1
		local 
			current_object: ALPHABET_1
			is_alphabetic_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			is_alphabetic_result := current_object.is_alphabetic
		end

	test_ALPHABET_1_is_uppercase_1
		local 
			current_object: ALPHABET_1
			is_uppercase_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			is_uppercase_result := current_object.is_uppercase
		end

	test_ALPHABET_1_is_lowercase_1
		local 
			current_object: ALPHABET_1
			is_lowercase_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			is_lowercase_result := current_object.is_lowercase
		end

	test_ALPHABET_1_is_digit_1
		local 
			current_object: ALPHABET_1
			is_digit_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			is_digit_result := current_object.is_digit
		end

	test_ALPHABET_1_set_vowel_1
		local 
			current_object: ALPHABET_1
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			current_object.set_vowel
		end

	test_ALPHABET_1_set_alphabetic_1
		local 
			current_object: ALPHABET_1
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			current_object.set_alphabetic
		end

	test_ALPHABET_1_set_uppercase_1
		local 
			current_object: ALPHABET_1
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			current_object.set_uppercase
		end

	test_ALPHABET_1_set_lowercase_1
		local 
			current_object: ALPHABET_1
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			current_object.set_lowercase
		end

	test_ALPHABET_1_set_digit_1
		local 
			current_object: ALPHABET_1
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			current_object.set_digit
		end

	test_ALPHABET_1_get_alphabetic_set_1
		local 
			current_object: ALPHABET_1
			get_alphabetic_set_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			get_alphabetic_set_result := current_object.get_alphabetic_set
		end

	test_ALPHABET_1_get_uppercase_set_1
		local 
			current_object: ALPHABET_1
			get_uppercase_set_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			get_uppercase_set_result := current_object.get_uppercase_set
		end

	test_ALPHABET_1_get_lowercase_set_1
		local 
			current_object: ALPHABET_1
			get_lowercase_set_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			get_lowercase_set_result := current_object.get_lowercase_set
		end

	test_ALPHABET_1_get_vowel_set_1
		local 
			current_object: ALPHABET_1
			get_vowel_set_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			get_vowel_set_result := current_object.get_vowel_set
		end

	test_ALPHABET_1_get_digit_set_1
		local 
			current_object: ALPHABET_1
			get_digit_set_result: BOOLEAN
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			get_digit_set_result := current_object.get_digit_set
		end

	test_ALPHABET_1_driver_1
		local 
			current_object: ALPHABET_1
			op: INTEGER_32
			driver_result: SIMPLE_ARRAY [BOOLEAN]
		do
			create current_object.make (Void)
			{P_INTERNAL}.set_boolean_field_ ("vowel_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("vowel", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("alphabetic", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("digit", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("uppercase", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase_set", current_object, false)
			{P_INTERNAL}.set_boolean_field_ ("lowercase", current_object, false)
			{P_INTERNAL}.set_character_8_field_ ("c", current_object, a)
			op := 0
			driver_result := current_object.driver (op)
		end

end
