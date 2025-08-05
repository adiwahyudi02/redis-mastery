# set key
set key value

# get key
get key

# delete key
del key

# append value to key
append key value

# get all keys
keys *

# get all keys with pattern
keys pattern



# cases

set test "hello world"

get test

exists test

append test " from redis"

get test

keys *

keys tes*

del test

get test

keys *

