# A Redis Hash is a map between string field names and string values, ideal for representing objects (e.g., a user, a product, a book).
# Think of it like a JSON object or a dictionary.

# Set individual fields
HSET user:1 name "John"
HSET user:1 email "john@example.com"
HSET user:1 age "30"

# Set multiple fields at once
HSET user:2 name "Jane" email "jane@example.com" age "25"

# Get a specific field
HGET user:1 name
# Returns: "John"

# Get all fields and values
HGETALL user:1
# Returns: ["name", "John", "email", "john@example.com", "age", "30"]

# Check if a field exists
HEXISTS user:1 email
# Returns: 1 (true)

# Delete a field
HDEL user:1 age

# Get number of fields
HLEN user:1
# Returns: 2

# Increment a numeric field
HINCRBY user:1 age 1
