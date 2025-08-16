def stock_picker( array )
    profit = 0
    min = 0
    max_profit_day = []
    array.each_with_index do | buying_price , buy_day| 
        array.each_with_index do | selling_price , sell_day| 
            gain =  selling_price - buying_price
            # check for highest profit. and the day it can happen.
            if ( gain > profit ) & ( buy_day < sell_day)
                profit = gain
                max_profit_day = [buy_day, sell_day]   
            end
        end
    end
    return max_profit_day
end

p stock_picker([17,1,3,6,9,15,8,6,18])