
# Persistence allows Redis to save data to disk so it can be recovered after a restart.

# Redis supports two persistence options:
# 1. RDB (snapshot-based): saves the state at intervals.
# 2. AOF (append-only file): logs every write operation.

# You can configure persistence in the redis.conf file using:
# - RDB options: save, dbfilename, dir
# - AOF options: appendonly, appendfilename, appendfsync

# You can enable one or both. RDB is good for backups, while AOF offers better durability.

# Persistence ensures your data isn't lost if Redis restarts or crashes, unless
# explicitly disabled.

# BUT Redis has command to force store data to disk

# Synchronously save the dataset to disk.
save

# Asynchronously save the dataset to disk
bgsave
