class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_PERIMETER_DRIVER_1
		do
				test_PERIMETER_1_square_1
				test_PERIMETER_1_pentagon_1
				test_PERIMETER_1_hexagon_1
				test_PERIMETER_1_rectangle_1
				test_PERIMETER_1_triangle_1
				test_PERIMETER_1_trapezium_1
				test_PERIMETER_DRIVER_1_driver_1
		end

	test_PERIMETER_1_square_1
		local 
			current_object: PERIMETER_1
			a_x: INTEGER_32
			square_result: INTEGER_32
		do
			create current_object
			a_x := 1
			square_result := current_object.square (a_x)
		end

	test_PERIMETER_1_pentagon_1
		local 
			current_object: PERIMETER_1
			a_x: INTEGER_32
			pentagon_result: INTEGER_32
		do
			create current_object
			a_x := 1
			pentagon_result := current_object.pentagon (a_x)
		end

	test_PERIMETER_1_hexagon_1
		local 
			current_object: PERIMETER_1
			a_x: INTEGER_32
			hexagon_result: INTEGER_32
		do
			create current_object
			a_x := 1
			hexagon_result := current_object.hexagon (a_x)
		end

	test_PERIMETER_1_rectangle_1
		local 
			current_object: PERIMETER_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			rectangle_result: INTEGER_32
		do
			create current_object
			a_x := 1
			a_y := 101
			rectangle_result := current_object.rectangle (a_x, a_y)
		end

	test_PERIMETER_1_triangle_1
		local 
			current_object: PERIMETER_1
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			triangle_result: INTEGER_32
		do
			create current_object
			a_x := 1
			a_y := 101
			a_z := 15332
			triangle_result := current_object.triangle (a_x, a_y, a_z)
		end

	test_PERIMETER_1_trapezium_1
		local 
			current_object: PERIMETER_1
			a_w: INTEGER_32
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			trapezium_result: INTEGER_32
		do
			create current_object
			a_w := 1
			a_x := 101
			a_y := 15332
			a_z := 210
			trapezium_result := current_object.trapezium (a_w, a_x, a_y, a_z)
		end

	test_PERIMETER_DRIVER_1_driver_1
		local 
			current_object: PERIMETER_DRIVER_1
			a_select: INTEGER_32
			a_w: INTEGER_32
			a_x: INTEGER_32
			a_y: INTEGER_32
			a_z: INTEGER_32
			a_short: INTEGER_32
			a_long: INTEGER_32
			driver_result: INTEGER_32
		do
			create current_object
			a_select := 4
			a_w := 1
			a_x := 15332
			a_y := 210
			a_z := 889
			a_short := 8225
			a_long := 20870
			driver_result := current_object.driver (a_select, a_w, a_x, a_y, a_z, a_short, a_long)
		end

end
