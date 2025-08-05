# Protected mode is a safety feature in Redis that prevents the server from being
# accessed by unauthorized users when no authentication is set and Redis is accessible
# over the network (e.g., bound to 0.0.0.0).

# When enabled, Redis will reject commands from remote clients unless properly secured.

# You can configure this in the redis.conf file:
#   protected-mode yes   (default, recommended)
#   protected-mode no    (only if Redis is firewalled or access is otherwise restricted)

# It is strongly recommended to leave protected mode enabled unless you fully control
# and trust the environment Redis is running in.