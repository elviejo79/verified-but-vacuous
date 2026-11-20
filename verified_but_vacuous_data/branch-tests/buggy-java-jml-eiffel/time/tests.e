class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_TIME_1
		do
				test_TIME_1_make_1
				test_TIME_1_make_2_1
				test_TIME_1_set_second_1
				test_TIME_1_set_minute_1
				test_TIME_1_set_hour_1
				test_TIME_1_get_time_1
				test_TIME_1_get_second_1
				test_TIME_1_get_minute_1
				test_TIME_1_get_hour_1
				test_TIME_1_convert_to_seconds_1
				test_TIME_1_decr_1
				test_TIME_1_decr_2
				test_TIME_1_decr_3
				test_TIME_1_decr_4
				test_TIME_1_timer_1
				test_TIME_1_timer_2
				test_TIME_1_timer_3
				test_TIME_1_timer_2_1
				test_TIME_1_is_time_zero_1
				test_TIME_1_reset_1
				test_TIME_1_later_than_1
				test_TIME_1_later_than_2
				test_TIME_1_later_than_3
				test_TIME_1_later_than_4
				test_TIME_1_equals_1
				test_TIME_1_trusted_difference_1
				test_TIME_1_trusted_difference_2
				test_TIME_1_trusted_difference_3
				test_TIME_1_trusted_difference_4
				test_TIME_1_difference_1
				test_TIME_1_time_options_1
				test_TIME_1_time_options_2
				test_TIME_1_time_options_3
				test_TIME_1_time_options_4
				test_TIME_1_time_options_5
				test_TIME_1_time_options_6
				test_TIME_1_time_options_7
				test_TIME_1_time_options_8
				test_TIME_1_time_options_9
		end

	test_TIME_1_make_1
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			current_object.make
		end

	test_TIME_1_make_2_1
		local 
			current_object: TIME_1
			a_hour: INTEGER_32
			a_minute: INTEGER_32
			a_second: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			a_hour := 4
			a_minute := 31
			a_second := 29
			current_object.make_2 (a_hour, a_minute, a_second)
		end

	test_TIME_1_set_second_1
		local 
			current_object: TIME_1
			a_second: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			a_second := 40
			current_object.set_second (a_second)
		end

	test_TIME_1_set_minute_1
		local 
			current_object: TIME_1
			a_minute: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			a_minute := 40
			current_object.set_minute (a_minute)
		end

	test_TIME_1_set_hour_1
		local 
			current_object: TIME_1
			a_hour: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 29)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			a_hour := 4
			current_object.set_hour (a_hour)
		end

	test_TIME_1_get_time_1
		local 
			current_object: TIME_1
			get_time_result: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			get_time_result := current_object.get_time
		end

	test_TIME_1_get_second_1
		local 
			current_object: TIME_1
			get_second_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			get_second_result := current_object.get_second
		end

	test_TIME_1_get_minute_1
		local 
			current_object: TIME_1
			get_minute_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			get_minute_result := current_object.get_minute
		end

	test_TIME_1_get_hour_1
		local 
			current_object: TIME_1
			get_hour_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			get_hour_result := current_object.get_hour
		end

	test_TIME_1_convert_to_seconds_1
		local 
			current_object: TIME_1
			convert_to_seconds_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			convert_to_seconds_result := current_object.convert_to_seconds
		end

	test_TIME_1_decr_1
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 1)
			current_object.decr
		end

	test_TIME_1_decr_2
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 1)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			current_object.decr
		end

	test_TIME_1_decr_3
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			current_object.decr
		end

	test_TIME_1_decr_4
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			current_object.decr
		end

	test_TIME_1_timer_1
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 10)
			current_object.timer
		end

	test_TIME_1_timer_2
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 1)
			current_object.timer
		end

	test_TIME_1_timer_3
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 1)
			current_object.timer
		end

	test_TIME_1_timer_2_1
		local 
			current_object: TIME_1
			a_hour: INTEGER_32
			a_minute: INTEGER_32
			a_second: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 49)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 4)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			a_hour := 4
			a_minute := 31
			a_second := 29
			current_object.timer_2 (a_hour, a_minute, a_second)
		end

	test_TIME_1_is_time_zero_1
		local 
			current_object: TIME_1
			is_time_zero_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 40)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 17)
			is_time_zero_result := current_object.is_time_zero
		end

	test_TIME_1_reset_1
		local 
			current_object: TIME_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			current_object.reset
		end

	test_TIME_1_later_than_1
		local 
			current_object: TIME_1
			a_time: TIME_1
			later_than_result: BOOLEAN
		do
			create current_object.make
			create a_time.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, (- 2147483438))
			{P_INTERNAL}.set_integer_32_field_ ("second", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_time, (- 2147483439))
			later_than_result := current_object.later_than (a_time)
		end

	test_TIME_1_later_than_2
		local 
			current_object: TIME_1
			a_time: TIME_1
			later_than_result: BOOLEAN
		do
			create current_object.make
			create a_time.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, (- 1))
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 2147471544)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_time, (- 2))
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_time, 2147471544)
			later_than_result := current_object.later_than (a_time)
		end

	test_TIME_1_later_than_3
		local 
			current_object: TIME_1
			a_time: TIME_1
			later_than_result: BOOLEAN
		do
			create current_object.make
			create a_time.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 1)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 2147471544)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_time, 2147471544)
			later_than_result := current_object.later_than (a_time)
		end

	test_TIME_1_later_than_4
		local 
			current_object: TIME_1
			a_time: TIME_1
			later_than_result: BOOLEAN
		do
			create current_object.make
			create a_time.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, (- 1))
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 2147471544)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_time, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_time, (- 1))
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_time, 2147471544)
			later_than_result := current_object.later_than (a_time)
		end

	test_TIME_1_equals_1
		local 
			current_object: TIME_1
			a_object: ANY
			equals_result: BOOLEAN
		do
			create current_object.make
			create a_object
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			equals_result := current_object.equals (a_object)
		end

	test_TIME_1_trusted_difference_1
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			trusted_difference_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 16)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 1)
			trusted_difference_result := current_object.trusted_difference (a_start, a_stop)
		end

	test_TIME_1_trusted_difference_2
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			trusted_difference_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 17)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 1)
			trusted_difference_result := current_object.trusted_difference (a_start, a_stop)
		end

	test_TIME_1_trusted_difference_3
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			trusted_difference_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 11)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 1)
			trusted_difference_result := current_object.trusted_difference (a_start, a_stop)
		end

	test_TIME_1_trusted_difference_4
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			trusted_difference_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 11)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 1)
			trusted_difference_result := current_object.trusted_difference (a_start, a_stop)
		end

	test_TIME_1_difference_1
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			difference_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 29)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 48)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 4)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 0)
			difference_result := current_object.difference (a_start, a_stop)
		end

	test_TIME_1_time_options_1
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 29)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 4)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 49)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 4)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 38)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 15)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 22)
			a_sel := 0
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_2
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 29)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 7)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 5)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 17)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 19)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 38)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 15)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 22)
			a_sel := 1
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_3
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 29)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 7)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 5)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 17)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 19)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 9)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 15)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 22)
			a_sel := 2
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_4
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 25)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 28)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 10)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 46)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 45)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 11)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 46)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 45)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 11)
			a_sel := 3
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_5
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 25)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 28)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 11)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 46)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 46)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 13)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 45)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 45)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 14)
			a_sel := 3
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_6
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 29)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 7)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 5)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 17)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 19)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 38)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 15)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 22)
			a_sel := 4
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_7
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 31)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 47)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 21)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 45)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 8)
			a_sel := 2
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_8
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 25)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 28)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 10)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 40)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 40)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 1)
			a_sel := 3
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

	test_TIME_1_time_options_9
		local 
			current_object: TIME_1
			a_start: TIME_1
			a_stop: TIME_1
			a_sel: INTEGER_32
			time_options_result: TIME_1
		do
			create current_object.make
			create a_start.make
			create a_stop.make
			{P_INTERNAL}.set_integer_32_field_ ("second", current_object, 25)
			{P_INTERNAL}.set_integer_32_field_ ("minute", current_object, 28)
			{P_INTERNAL}.set_integer_32_field_ ("hour", current_object, 10)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_start, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_start, 40)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_start, 1)
			{P_INTERNAL}.set_integer_32_field_ ("second", a_stop, 0)
			{P_INTERNAL}.set_integer_32_field_ ("minute", a_stop, 40)
			{P_INTERNAL}.set_integer_32_field_ ("hour", a_stop, 0)
			a_sel := 4
			time_options_result := current_object.time_options (a_start, a_stop, a_sel)
		end

end
