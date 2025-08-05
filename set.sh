# A SET in Redis is a collection of unique and unordered strings. It is similar to a JavaScript Set or a Python set.

# Add one or more members to the set
SADD users "alice" "bob" "charlie"
# => 3 (3 elements added)

# Get all members of the set
SMEMBERS users
# => ["alice", "bob", "charlie"]

# Check if a member exists in the set
SISMEMBER users "bob"
# => 1 (true)

# Remove a member from the set
SREM users "alice"
# => 1 (removed)

# Get the number of elements in the set
SCARD users
# => 2

# Get and remove a random element from the set
SPOP users
# => "charlie" (removed)

# Add to another set
SADD admins "bob" "dave"

# Get members of both sets
SMEMBERS users
# => ["bob"]
SMEMBERS admins
# => ["bob", "dave"]

# Get the union of users and admins
SUNION users admins
# => ["bob", "dave"]

# Get the intersection of users and admins
SINTER users admins
# => ["bob"]

# Get the difference (admins who are not users)
SDIFF admins users
# => ["dave"]
