# A Sorted Set in Redis is similar to a regular Set, but each element is associated with a score,
# and elements are automatically sorted by score.

# Like a Set, elements are unique.
# Unlike a Set, each element has a score (a floating-point number).
# You can get elements in sorted order, by score or rank.

# Add elements with scores
ZADD leaderboard 100 "Alice"
ZADD leaderboard 150 "Bob"
ZADD leaderboard 120 "Charlie"
# Adds elements with scores to the sorted set `leaderboard`

# Get all elements sorted by score (lowest to highest)
ZRANGE leaderboard 0 -1 WITHSCORES
# Returns: ["Alice", "100", "Charlie", "120", "Bob", "150"]


# Get all elements sorted by score (highest to lowest)
ZREVRANGE leaderboard 0 -1 WITHSCORES
# Returns: ["Bob", "150", "Charlie", "120", "Alice", "100"]

# Get score of a specific member
ZSCORE leaderboard "Charlie"
# Returns: "120"

# Increment the score of a member
ZINCRBY leaderboard 20 "Alice"
# Alice's score becomes 120

# Get the rank (position) of a member (ascending)
ZRANK leaderboard "Alice"
# Returns: 0 (Alice is now tied with Charlie at score 120)

# Get the rank (position) of a member (descending)
ZREVRANK leaderboard "Alice"
# Returns: 2

#  Remove a member
ZREM leaderboard "Charlie"
# Removes "Charlie" from the leaderboard

# Remove by score range
ZREMRANGEBYSCORE leaderboard 0 110
# Removes all members with scores between 0 and 110

# Remove by rank range
ZREMRANGEBYRANK leaderboard 0 1
# Removes the lowest two ranked members