note
    description: "Tests of ACCOUNT."
    testing: "type/manual"

class
    TEST_ACCOUNT

inherit
    EQA_TEST_SET

feature -- Test routines

    test_new_account
            -- Is a new account empty?
        local
            account: ACCOUNT
        do
            create account.make
            assert ("no_deposits", account.deposit_count = 0)
            assert ("no_balance", account.balance = 0)
        end

    test_deposit
            -- Do two deposits add to the balance?
        local
            account: ACCOUNT
        do
            create account.make
            account.deposit (100)
            account.deposit (50)
            assert ("two_deposits", account.deposit_count = 2)
            assert ("balance_is_the_sum", account.balance = 150)
        end

end
