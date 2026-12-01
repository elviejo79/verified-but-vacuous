note
    description: "Deposits made to an account: how many, and their sum."

class
    DEPOSIT_LIST

create
    make

feature {NONE} -- Initialization

    make
            -- Start with no deposits.
        note
            status: creator
        do
        ensure
            no_deposits: count = 0
            no_total: total = 0
        end

feature -- Measurement

    count: INTEGER
            -- Number of deposits.

    total: INTEGER
            -- Sum of all the deposits.

feature -- Element change

    extend (sum: INTEGER)
            -- Add a deposit of `sum'.
        do
            count := count + 1
            total := total + sum
        ensure
            one_more: count = old count + 1
            added: total = old total + sum
        end

end
