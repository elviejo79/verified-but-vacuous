class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs 

	test_BANK_ACCOUNT_1
		do
				test_BANK_ACCOUNT_1_make_1
				test_BANK_ACCOUNT_1_make_with_balance_1
				test_BANK_ACCOUNT_1_make_with_balance_2
				test_BANK_ACCOUNT_1_make_with_balance_and_previous_transaction_1
				test_BANK_ACCOUNT_1_make_with_balance_and_previous_transaction_2
				test_BANK_ACCOUNT_1_get_balance_1
				test_BANK_ACCOUNT_1_get_previous_transaction_1
				test_BANK_ACCOUNT_1_is_valid_amount_1
				test_BANK_ACCOUNT_1_is_valid_amount_2
				test_BANK_ACCOUNT_1_is_valid_balance_amount_1
				test_BANK_ACCOUNT_1_is_valid_balance_amount_2
				test_BANK_ACCOUNT_1_deposit_1
				test_BANK_ACCOUNT_1_deposit_2
				test_BANK_ACCOUNT_1_deposit_3
				test_BANK_ACCOUNT_1_withdraw_1
				test_BANK_ACCOUNT_1_withdraw_2
				test_BANK_ACCOUNT_1_withdraw_3
				test_BANK_ACCOUNT_1_withdraw_4
				test_BANK_ACCOUNT_1_check_withdrawal_1
				test_BANK_ACCOUNT_1_check_withdrawal_2
				test_BANK_ACCOUNT_1_check_withdrawal_3
				test_BANK_ACCOUNT_1_check_withdrawal_4
				test_BANK_ACCOUNT_1_check_withdrawal_5
				test_BANK_ACCOUNT_1_foreign_transfer_1
				test_BANK_ACCOUNT_1_foreign_transfer_2
				test_BANK_ACCOUNT_1_foreign_transfer_3
				test_BANK_ACCOUNT_1_foreign_transfer_4
				test_BANK_ACCOUNT_1_foreign_deposit_1
				test_BANK_ACCOUNT_1_foreign_deposit_2
				test_BANK_ACCOUNT_1_foreign_deposit_3
				test_BANK_ACCOUNT_1_withdraw_by_cash_back_1
				test_BANK_ACCOUNT_1_withdraw_by_cash_back_2
				test_BANK_ACCOUNT_1_withdraw_by_cash_back_3
				test_BANK_ACCOUNT_1_withdraw_by_cash_back_4
				test_BANK_ACCOUNT_1_atm_withdraw_1
				test_BANK_ACCOUNT_1_atm_withdraw_2
				test_BANK_ACCOUNT_1_atm_withdraw_3
				test_BANK_ACCOUNT_1_atm_withdraw_4
				test_BANK_ACCOUNT_1_interest_after_year_1
				test_BANK_ACCOUNT_1_interest_after_year_2
				test_BANK_ACCOUNT_1_interest_after_year_3
				test_BANK_ACCOUNT_1_interest_after_year_4
				test_BANK_ACCOUNT_1_menu_1
		end

	test_BANK_ACCOUNT_1_make_1
		local 
			current_object: BANK_ACCOUNT_1
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			current_object.make
		end

	test_BANK_ACCOUNT_1_make_with_balance_1
		local 
			current_object: BANK_ACCOUNT_1
			current_balance: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			current_balance := (- 2147483548)
			current_object.make_with_balance (current_balance)
		end

	test_BANK_ACCOUNT_1_make_with_balance_2
		local 
			current_object: BANK_ACCOUNT_1
			current_balance: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			current_balance := 1
			current_object.make_with_balance (current_balance)
		end

	test_BANK_ACCOUNT_1_make_with_balance_and_previous_transaction_1
		local 
			current_object: BANK_ACCOUNT_1
			current_balance: INTEGER_32
			a_previous_transaction: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			current_balance := (- 2147483548)
			a_previous_transaction := (- 2147468317)
			current_object.make_with_balance_and_previous_transaction (current_balance, a_previous_transaction)
		end

	test_BANK_ACCOUNT_1_make_with_balance_and_previous_transaction_2
		local 
			current_object: BANK_ACCOUNT_1
			current_balance: INTEGER_32
			a_previous_transaction: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			current_balance := 1
			a_previous_transaction := (- 2147468317)
			current_object.make_with_balance_and_previous_transaction (current_balance, a_previous_transaction)
		end

	test_BANK_ACCOUNT_1_get_balance_1
		local 
			current_object: BANK_ACCOUNT_1
			get_balance_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			get_balance_result := current_object.get_balance
		end

	test_BANK_ACCOUNT_1_get_previous_transaction_1
		local 
			current_object: BANK_ACCOUNT_1
			get_previous_transaction_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			get_previous_transaction_result := current_object.get_previous_transaction
		end

	test_BANK_ACCOUNT_1_is_valid_amount_1
		local 
			current_object: BANK_ACCOUNT_1
			a_amount: INTEGER_32
			is_valid_amount_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			a_amount := 1
			is_valid_amount_result := current_object.is_valid_amount (a_amount)
		end

	test_BANK_ACCOUNT_1_is_valid_amount_2
		local 
			current_object: BANK_ACCOUNT_1
			a_amount: INTEGER_32
			is_valid_amount_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			a_amount := (- 2147483548)
			is_valid_amount_result := current_object.is_valid_amount (a_amount)
		end

	test_BANK_ACCOUNT_1_is_valid_balance_amount_1
		local 
			current_object: BANK_ACCOUNT_1
			a_balance: INTEGER_32
			a_amount: INTEGER_32
			is_valid_balance_amount_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			a_balance := 15332
			a_amount := 15332
			is_valid_balance_amount_result := current_object.is_valid_balance_amount (a_balance, a_amount)
		end

	test_BANK_ACCOUNT_1_is_valid_balance_amount_2
		local 
			current_object: BANK_ACCOUNT_1
			a_balance: INTEGER_32
			a_amount: INTEGER_32
			is_valid_balance_amount_result: BOOLEAN
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			a_balance := 100
			a_amount := 101
			is_valid_balance_amount_result := current_object.is_valid_balance_amount (a_balance, a_amount)
		end

	test_BANK_ACCOUNT_1_deposit_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1
			current_object.deposit (amount)
		end

	test_BANK_ACCOUNT_1_deposit_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1
			current_object.deposit (amount)
		end

	test_BANK_ACCOUNT_1_deposit_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147468317)
			current_object.deposit (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.withdraw (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 889)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 889
			current_object.withdraw (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1
			current_object.withdraw (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_4
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.withdraw (amount)
		end

	test_BANK_ACCOUNT_1_check_withdrawal_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.check_withdrawal (amount)
		end

	test_BANK_ACCOUNT_1_check_withdrawal_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 938)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1
			current_object.check_withdrawal (amount)
		end

	test_BANK_ACCOUNT_1_check_withdrawal_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 938)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 939
			current_object.check_withdrawal (amount)
		end

	test_BANK_ACCOUNT_1_check_withdrawal_4
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 7)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 9443
			current_object.check_withdrawal (amount)
		end

	test_BANK_ACCOUNT_1_check_withdrawal_5
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 1)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.check_withdrawal (amount)
		end

	test_BANK_ACCOUNT_1_foreign_transfer_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147468317)
			current_object.foreign_transfer (amount)
		end

	test_BANK_ACCOUNT_1_foreign_transfer_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 1854825)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1766500
			current_object.foreign_transfer (amount)
		end

	test_BANK_ACCOUNT_1_foreign_transfer_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 100
			current_object.foreign_transfer (amount)
		end

	test_BANK_ACCOUNT_1_foreign_transfer_4
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2145508700)
			current_object.foreign_transfer (amount)
		end

	test_BANK_ACCOUNT_1_foreign_deposit_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1
			current_object.foreign_deposit (amount)
		end

	test_BANK_ACCOUNT_1_foreign_deposit_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 86
			current_object.foreign_deposit (amount)
		end

	test_BANK_ACCOUNT_1_foreign_deposit_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 0
			current_object.foreign_deposit (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_by_cash_back_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.withdraw_by_cash_back (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_by_cash_back_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 1186095)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 1210299
			current_object.withdraw_by_cash_back (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_by_cash_back_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 1)
			current_object.withdraw_by_cash_back (amount)
		end

	test_BANK_ACCOUNT_1_withdraw_by_cash_back_4
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 0
			current_object.withdraw_by_cash_back (amount)
		end

	test_BANK_ACCOUNT_1_atm_withdraw_1
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.atm_withdraw (amount)
		end

	test_BANK_ACCOUNT_1_atm_withdraw_2
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 893)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 889
			current_object.atm_withdraw (amount)
		end

	test_BANK_ACCOUNT_1_atm_withdraw_3
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 893)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := 890
			current_object.atm_withdraw (amount)
		end

	test_BANK_ACCOUNT_1_atm_withdraw_4
		local 
			current_object: BANK_ACCOUNT_1
			amount: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			amount := (- 2147483548)
			current_object.atm_withdraw (amount)
		end

	test_BANK_ACCOUNT_1_interest_after_year_1
		local 
			current_object: BANK_ACCOUNT_1
			interest_after_year_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 20000)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			interest_after_year_result := current_object.interest_after_year
		end

	test_BANK_ACCOUNT_1_interest_after_year_2
		local 
			current_object: BANK_ACCOUNT_1
			interest_after_year_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 20001)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			interest_after_year_result := current_object.interest_after_year
		end

	test_BANK_ACCOUNT_1_interest_after_year_3
		local 
			current_object: BANK_ACCOUNT_1
			interest_after_year_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 300000)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			interest_after_year_result := current_object.interest_after_year
		end

	test_BANK_ACCOUNT_1_interest_after_year_4
		local 
			current_object: BANK_ACCOUNT_1
			interest_after_year_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 300001)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			interest_after_year_result := current_object.interest_after_year
		end

	test_BANK_ACCOUNT_1_menu_1
		local 
			current_object: BANK_ACCOUNT_1
			option: INTEGER_32
			amount: INTEGER_32
			menu_result: INTEGER_32
		do
			create current_object.make
			{P_INTERNAL}.set_integer_32_field_ ("balance", current_object, 0)
			{P_INTERNAL}.set_integer_32_field_ ("previous_transaction", current_object, 0)
			option := 0
			amount := (- 2147483439)
			menu_result := current_object.menu (option, amount)
		end

end
