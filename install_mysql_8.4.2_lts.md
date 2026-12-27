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

## Settings that a server with many bots needs

By default MySQL waits for the disk twice after every save, and it keeps a second copy of every change (the binlog).
The game server saves the characters one after the other. With many new bots the logins of players have to wait for it.
On our test server MySQL waited 3.1 hours of 55 for the binlog alone, and the binlog took 34 GB of the 37 GB on the disk.

| Setting | Default | Here | What you give up |
|---|---|---|---|
| `disable_log_bin` | binlog on | off | Copies to a second MySQL server, and going back to any moment in time. Make backups |
| `innodb_flush_log_at_trx_commit` | 1 | 2 | Only when the power fails or the system crashes: the last second. Not when MySQL or the game server stops |
| `innodb_buffer_pool_size` | 128 MB | 5 GB | Memory. All databases together are about 3 GB, so there is room to grow |
| `innodb_redo_log_capacity` | 100 MB | 2 GB | Disk space |

Do this with the game server stopped, and after a backup:

1. Delete the old binlogs. Not when you copy your databases to a second MySQL server:

   ```bash
   sudo mysql -e "PURGE BINARY LOGS BEFORE NOW()"
   ```

2. Put the settings in a file of their own:

   ```bash
   sudo tee /etc/mysql/mysql.conf.d/zz-acore.cnf > /dev/null <<'EOF'
   [mysqld]
   disable_log_bin
   innodb_flush_log_at_trx_commit = 2
   innodb_buffer_pool_size = 5G
   innodb_redo_log_capacity = 2G
   EOF
   ```

3. Restart and check. It has to show `log_bin` 0, `flush` 2 and `cache_gb` 5:

   ```bash
   sudo systemctl restart mysql
   sudo mysql -e "SELECT @@log_bin, @@innodb_flush_log_at_trx_commit AS flush, @@innodb_buffer_pool_size / 1024 / 1024 / 1024 AS cache_gb"
   ```

To go back, delete `zz-acore.cnf` and restart MySQL.

## More tuning

Optional, for a server with an NVMe disk, in `/etc/mysql/mysql.conf.d/mysqld.cnf`. The file `zz-acore.cnf` is read after
it, so its settings win:

```ini
[mysqld]
# ------------------ Memory Usage ------------------
innodb_buffer_pool_instances = 5
innodb_log_buffer_size = 64M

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
log_queries_not_using_indexes = 0           # 1 fills the log with harmless searches
```

Then restart and check:

```bash
sudo systemctl restart mysql
sudo journalctl -xeu mysql.service --no-pager | tail -n 30     # when the restart failed
mysql --help | grep my.cnf                                     # which my.cnf files are read
```
