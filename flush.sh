# Remove all keys from the current database
flushdb

# Remove all keys from all databases
flushall


# flushdb case
keys *

mget name1 name2 name3

flushdb

mget name1 name2 name3

keys *


# flushall case
set name "Adi Wahyudi"

select 1

set name "Adi Wahyudi"

flushall

get name

select 0



