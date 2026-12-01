note
    description: "Deposits made to an account, in the order made."

class
    DEPOSIT_LIST

inherit
    LINKED_LIST [INTEGER]

create
    make

feature -- Measurement

    total: INTEGER
            -- Sum of all the deposits.
        do
            across Current as d loop
                Result := Result + d
            end
        end

end
