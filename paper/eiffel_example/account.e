note -- (ref:documentation)
    description: "Simple bank accounts"

class
    ACCOUNT

create
    make

feature {NONE} -- Initialization

    make
            -- Open an account with no deposits.
        do -- (ref:implementation)
            create all_deposits.make
        ensure -- (ref:post_conditions)
            no_deposits: deposit_count = 0
        end

feature -- Access

    balance: INTEGER
            -- Current balance

    deposit_count: INTEGER
            -- Number of deposits made since opening
        do
            Result := all_deposits.count
        end

feature -- Element change

    deposit (sum: INTEGER)
            -- Add `sum' to account.
        require -- (ref:pre_conditions)
            non_negative: sum >= 0
        do
            all_deposits.extend (sum)
            balance := balance + sum
        ensure
            one_more_deposit: deposit_count = old deposit_count + 1
            updated: balance = old balance + sum
        end

feature {NONE} -- Implementation

    all_deposits: DEPOSIT_LIST
            -- List of deposits since account's opening.

invariant -- (ref:invariants)
    consistent_balance: balance = all_deposits.total

end -- class ACCOUNT
