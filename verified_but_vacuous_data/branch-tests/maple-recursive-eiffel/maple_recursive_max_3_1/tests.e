class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_MAPLE_RECURSIVE_MAX_3_1
		do
				test_MAPLE_RECURSIVE_MAX_3_1_max_1
				test_MAPLE_RECURSIVE_MAX_3_1_max_2
				test_MAPLE_RECURSIVE_MAX_3_1_max_3
		end

	test_MAPLE_RECURSIVE_MAX_3_1_max_1
		local 
			current_object: MAPLE_RECURSIVE_MAX_3_1
			x: INTEGER_32
			y: INTEGER_32
			z: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			x := (- 2147468316)
			y := (- 2147468318)
			z := (- 2147468317)
			max_result := current_object.max (x, y, z)
		end

	test_MAPLE_RECURSIVE_MAX_3_1_max_2
		local 
			current_object: MAPLE_RECURSIVE_MAX_3_1
			x: INTEGER_32
			y: INTEGER_32
			z: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			x := (- 2147482760)
			y := (- 2147482758)
			z := (- 2147482759)
			max_result := current_object.max (x, y, z)
		end

	test_MAPLE_RECURSIVE_MAX_3_1_max_3
		local 
			current_object: MAPLE_RECURSIVE_MAX_3_1
			x: INTEGER_32
			y: INTEGER_32
			z: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			x := (- 2147468316)
			y := (- 2147468317)
			z := (- 2147468316)
			max_result := current_object.max (x, y, z)
		end

end
