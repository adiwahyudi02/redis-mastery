# Insert value(s) at the head (left)
LPUSH mylist "apple" "banana" "cherry"
# List becomes: ["cherry", "banana", "apple"]

# Insert value(s) at the tail (right)
RPUSH mylist "date"
# List becomes: ["cherry", "banana", "apple", "date"]

# Remove and return the first element
LPOP mylist
# Returns "cherry", List becomes: ["banana", "apple", "date"]

# Remove and return the last element
RPOP mylist
# Returns "date", List becomes: ["banana", "apple"]

#	Get a range of elements
# -1 is the last element
LRANGE mylist 0 -1
# Returns all elements: ["banana", "apple"]


# Get the number of elements in the list
LLEN mylist
# Returns: 2 (if mylist contains 2 elements)

# Remove elements matching value
LREM mylist 1 apple
# Removes the first occurrence of "apple" from the list
# Returns: 1 (number of removed elements)

# Set the value at a specific index
LSET mylist 0 mango
# Sets index 0 to "mango"
# Returns: OK

# Get the element at a specific index
LINDEX mylist 1
# Returns: "banana" (element at index 1)

# Trim the list to the specified range
LTRIM mylist 0 0
# Trims mylist to keep only index 0
# Returns: OK