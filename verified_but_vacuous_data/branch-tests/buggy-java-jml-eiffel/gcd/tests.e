class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_GCD_1
		do
				test_GCD_1_div_1
				test_GCD_1_divides_both_1
				test_GCD_1_abs_1
				test_GCD_1_min_1
				test_GCD_1_max_1
				test_GCD_1_gcd_1
				test_GCD_1_gcd_2
				test_GCD_1_gcd_3
				test_GCD_1_gcd_4
				test_GCD_1_gcd_5
				test_GCD_1_gcd_6
		end

	test_GCD_1_div_1
		local 
			current_object: GCD_1
			n: INTEGER_32
			d: INTEGER_32
			div_result: INTEGER_32
		do
			create current_object
			n := (- 2147483548)
			d := (- 1)
			div_result := current_object.div (n, d)
		end

	test_GCD_1_divides_both_1
		local 
			current_object: GCD_1
			d: INTEGER_32
			n1: INTEGER_32
			n2: INTEGER_32
			divides_both_result: BOOLEAN
		do
			create current_object
			d := (- 1)
			n1 := (- 2147483548)
			n2 := (- 2147468317)
			divides_both_result := current_object.divides_both (d, n1, n2)
		end

	test_GCD_1_abs_1
		local 
			current_object: GCD_1
			num: INTEGER_32
			abs_result: INTEGER_32
		do
			create current_object
			num := (- 2147468317)
			abs_result := current_object.abs (num)
		end

	test_GCD_1_min_1
		local 
			current_object: GCD_1
			num_1: INTEGER_32
			num_2: INTEGER_32
			min_result: INTEGER_32
		do
			create current_object
			num_1 := (- 2147468317)
			num_2 := (- 2147483439)
			min_result := current_object.min (num_1, num_2)
		end

	test_GCD_1_max_1
		local 
			current_object: GCD_1
			num_1: INTEGER_32
			num_2: INTEGER_32
			max_result: INTEGER_32
		do
			create current_object
			num_1 := (- 2147468317)
			num_2 := (- 2147483439)
			max_result := current_object.max (num_1, num_2)
		end

	test_GCD_1_gcd_1
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := 0
			arg_num2 := 0
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

	test_GCD_1_gcd_2
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := (- 1)
			arg_num2 := 0
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

	test_GCD_1_gcd_3
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := 0
			arg_num2 := (- 4)
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

	test_GCD_1_gcd_4
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := (- 3)
			arg_num2 := 2
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

	test_GCD_1_gcd_5
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := (- 2147483647)
			arg_num2 := 1
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

	test_GCD_1_gcd_6
		local 
			current_object: GCD_1
			arg_num1: INTEGER_32
			arg_num2: INTEGER_32
			gcd_result: INTEGER_32
		do
			create current_object
			arg_num1 := 16
			arg_num2 := (- 66)
			gcd_result := current_object.gcd (arg_num1, arg_num2)
		end

end
