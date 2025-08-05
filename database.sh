# Naming database conventions for redis only use numbers
# Database 0 is the default database
# Database 15 is the last database, You can setup amount of databases in config file (databases 16)


# Select database
select 0
select 1
select 2

# Select 100 will be error because the maximum of databases is 15
select 100


