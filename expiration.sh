# Set a key's time to live in seconds
expire key seconds

# Set the value and the expiration of a key
setex key seconds value

# Get the time to live for a key
# - returns -1 if the key does not have an associated expire
# - returns -2 if the key does not exist
# - return the rest of the time to live in seconds
ttl key



# cases

set hi "hello world"

expire hi 10

ttl hi

get hi



setex hi 10 "hello world"

ttl hi

get hi




