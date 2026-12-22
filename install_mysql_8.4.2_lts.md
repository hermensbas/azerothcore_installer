# MySQL 8.4 (LTS)

`install` installs the `mysql-server` package of Ubuntu. For MySQL 8.4, add the MySQL repository first.
Upgrading an existing database this way is not tested: make a backup, or export your characters with the
`.pdump` command.

## Install

Look up the latest package on https://dev.mysql.com/downloads/repo/apt/, then:

```bash
wget https://dev.mysql.com/get/mysql-apt-config_0.8.32-1_all.deb
sudo dpkg -i mysql-apt-config_0.8.32-1_all.deb     # choose 8.4 LTS
sudo apt update
sudo apt install mysql-server
```

## Tuning

For 64 GB of memory and an NVMe disk, in `/etc/mysql/mysql.conf.d/mysqld.cnf`:

```ini
[mysqld]
# ------------------ Memory Usage ------------------
innodb_buffer_pool_size = 24G
innodb_buffer_pool_instances = 8
innodb_log_buffer_size = 512M
innodb_redo_log_capacity = 2G

# ------------------ I/O & NVMe Tuning ------------------
innodb_flush_method = O_DIRECT              # Avoid OS cache — best for NVMe
innodb_use_fdatasync = ON
innodb_io_capacity = 8000                   # Pushes high IOPS for writes
innodb_io_capacity_max = 16000              # Maximize during bursts

# ------------------ Temp Tables & Buffers ------------------
tmp_table_size = 256M
max_heap_table_size = 256M
join_buffer_size = 2M
sort_buffer_size = 4M
read_buffer_size = 2M
read_rnd_buffer_size = 1M

# ------------------ Concurrency / Threads ------------------
thread_handling = one-thread-per-connection
thread_cache_size = 64
max_connections = 300
table_open_cache = 4000
open_files_limit = 65535

# ------------------ Locking/Deadlocks ------------------
innodb_lock_wait_timeout = 10
innodb_deadlock_detect = ON

# ------------------ File & Table Management ------------------
innodb_file_per_table = 1

# ------------------ Logging / Debug ------------------
slow_query_log = 1
slow_query_log_file = /var/log/mysql/mysql-slow.log
long_query_time = 1
log_queries_not_using_indexes = 1
binlog_expire_logs_seconds = 604800         # 7 days
```

Then restart and check:

```bash
sudo systemctl restart mysql
sudo mysql -e "SHOW VARIABLES LIKE 'innodb_buffer_pool_size'"
sudo journalctl -xeu mysql.service --no-pager | tail -n 30     # when the restart failed
mysql --help | grep my.cnf                                     # which my.cnf files are read
```
