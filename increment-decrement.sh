# Can prevent race conditions

# Increment the value of a key
incr key

# Decrement the value of a key
decr key

# Increment the value of a key by a given amount
incrby key increment

# Decrement the value of a key by a given amount
decrby key decrement


# cases
incr counter
incr counter
incr counter

get counter

decr counter
decr counter

get counter


incrby counter 5
incrby counter 5
incrby counter 5

get counter

decrby counter 3
decrby counter 3
decrby counter 3
decrby counter 3

get counter
