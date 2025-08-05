
# Starting from Redis 6.0, Redis supports Access Control Lists (ACLs) to manage
# fine-grained user permissions.

# With ACLs, you can define:
# - Multiple users
# - Per-user passwords
# - Which commands each user can run
# - Which key patterns each user can access

# You can configure authorization settings in the redis.conf file using lines like:
#   user default on >admin123 ~* +@all
#   user readonly on >readonlypass ~* +@read

# This provides stronger access control than a single global password and is ideal
# for multi-user environments or limiting access for specific applications.