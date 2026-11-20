class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_ADDLOOP_1
		do
				test_ADDLOOP_1_add_loop_1
				test_ADDLOOP_1_add_loop_2
				test_ADDLOOP_1_add_loop_3
				test_ADDLOOP_1_add_loop_4
				test_ADDLOOP_1_add_loop_5
				test_ADDLOOP_1_add_loop_6
		end

	test_ADDLOOP_1_add_loop_1
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := (- 2147471360)
			y := 3044
			add_loop_result := current_object.add_loop (x, y)
		end

	test_ADDLOOP_1_add_loop_2
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := (- 2147468317)
			y := 1
			add_loop_result := current_object.add_loop (x, y)
		end

	test_ADDLOOP_1_add_loop_3
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := (- 2147468317)
			y := 102
			add_loop_result := current_object.add_loop (x, y)
		end

	test_ADDLOOP_1_add_loop_4
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := 5894
			y := (- 2147474212)
			add_loop_result := current_object.add_loop (x, y)
		end

	test_ADDLOOP_1_add_loop_5
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := (- 2147468317)
			y := (- 1)
			add_loop_result := current_object.add_loop (x, y)
		end

	test_ADDLOOP_1_add_loop_6
		local 
			current_object: ADDLOOP_1
			x: INTEGER_32
			y: INTEGER_32
			add_loop_result: INTEGER_32
		do
			create current_object
			x := (- 2147468316)
			y := (- 2)
			add_loop_result := current_object.add_loop (x, y)
		end

end
