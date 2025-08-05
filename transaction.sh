# Redis transactions allow a group of commands to be executed as a single, atomic operation.
# This means that either all commands within the transaction are successfully executed, or none of them are. 

# start the start of a transaction block
multi

# execute all commands issued after multi
exec

# discard all commands issued after multi
discard


# exec case
multi

set fruit "apple"

set color "red"

set size "big"

# all comand will be queued, a bit different concept with relational database
get fruit

exec

mget fruit color size


# discard case
multi

set one "One"

set two "Two"

set three "Three"

discard

mget one two three


