# Normally, when a Redis client sends a command to the server, it waits for the server's response before sending the next command.
# This synchronous approach incurs latency due to the network RTT for each command.
# Pipelining allows the client to send multiple Redis commands to the server in a single batch without waiting for individual responses.
# The server then processes these commands sequentially and returns all the responses in a single reply to the client.

redis-cli -h localhost -p 6379 -n database --pipe < file.txt


# cases
redis-cli -h localhost -p 6379 -n 0 --pipe < bulk-command.txt

redis-cli -h localhost -p 6379

mget name1 name2 name3 name4