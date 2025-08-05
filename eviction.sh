# Redis eviction is a memory management mechanism that comes into play
# when the Redis server reaches its memory limit (as set by maxmemory).

# By default, Redis has no memory limit, and will keep allocating memory
# until the system runs out — which can lead to crashes or the OOM killer
# killing Redis.

# -----------------------------------------
# CONFIGURATION
# -----------------------------------------

# You can configure memory eviction behavior in redis.conf with:

# 1. maxmemory
#    Sets the maximum amount of memory Redis is allowed to use.
#    Example:
#      maxmemory 256mb

# 2. maxmemory-policy
#    Determines what Redis does when the memory limit is reached.

# Available policies:
# - noeviction          -> (default) returns an error when memory is full
# - allkeys-lru         -> evict least recently used key, among all keys
# - volatile-lru        -> evict least recently used key, only from keys with an expiry
# - allkeys-random      -> evict random key, among all keys
# - volatile-random     -> evict random key, only from keys with an expiry
# - volatile-ttl        -> evict key with shortest time-to-live
# - allkeys-lfu         -> evict least frequently used key, among all keys (Redis >= 4.0)
# - volatile-lfu        -> evict least frequently used key, only from keys with an expiry

# Example configuration:
#   maxmemory 512mb
#   maxmemory-policy allkeys-lru
