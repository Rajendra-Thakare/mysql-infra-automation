# MySQL/MariaDB Infrastructure Automation

This repository contains my local infrastructure automation scripts, database configurations, and cron schedules. It is designed to run in lightweight Linux environments to monitor system health and log metrics directly into a MariaDB database engine.

## Features
* **Manual Service Management:** Bypasses missing systemd architectures using manual daemon initialization (`mariadbd-safe`).
* **Automated Data Logging:** Custom Bash script parses core Linux performance metrics (Kernel version, Disk space utilization).
* **Scheduled Execution:** Integrated with Linux System Cron tables for automated, hands-off metrics tracking.

## Technology Stack
* **OS:** Linux (Ubuntu/Termux)
* **Database:** MariaDB (v11.8+)
* **Scripting:** Bash
