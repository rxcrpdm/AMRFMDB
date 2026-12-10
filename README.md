# AMR Fleet Management System --- Phase 3 RDBMS

This directory contains the relational database components for Phase 3 of the Autonomous Mobile Robot Fleet Management (AMRFM) project. It includes MySQL database setup scripts, database lifecycle controls, and Python services that interact with the database.


## Github Repository

Repository URL: https://github.com/rxcrpdm/AMRFMDB/tree/main

ssh based git clone handle: git@github.com:rxcrpdm/AMRFMDB.git

https based git clone handle: https://github.com/rxcrpdm/AMRFMDB.git

## Host Operating System

All the scripts and application programs have been developed and tested in Ubuntu Linux 22.04.

## Directory structure

``` text
rdbms/
├── dbconfig/
│   ├── create_database.sql
│   ├── create_tables.sql
│   ├── create_user.sql
│   ├── delete_database.sql
│   ├── delete_user.sql
│   └── populate_tables.sql
├── dbctrl/
│   ├── dbstart.sh
│   ├── dbstatus.sh
│   └── dbstop.sh
├── services/
│   ├── robot_maintenance_history_manager.py
│   ├── robot_mission_assignment.py
│   ├── robot_mission_history_viewer.py
│   └── robot_status_monitor.py
└── setup/
    └── install.sh
```

## Directory and File Overview

### `rdbms/setup/` --- Database Server, Client, Python IDE Installation

  |File                                   |  Description                                                                        |
  |---------------------------------------|-------------------------------------------------------------------------------------|
  |`install.sh`                           | Installs MySQL, Python, the Python-MySQL connector, and the PyCharm IDE.   

### `rdbms/dbconfig/` --- Database configuration

This folder contains SQL scripts for creating, initializing, and removing the MySQL database and its user.

  |File                                   |  Description                                                 |
  |---------------------------------------|--------------------------------------------------------------|
  |`create_database.sql                 ` |  Creates the `AMRFM_DB` database.                            |
  |`create_tables.sql`                    |  Creates the tables in `AMRFM_DB`.                           |
  |`create_user.sql`                      |  Creates the MySQL user `racrv` for access to `AMRFM_DB`.    |
  |`populate_tables.sql`                  |  Populates the database tables with data.                    |
  |`delete_database.sql`                  |  Deletes the `AMRFM_DB` database.                            |
  |`delete_user.sql`                      |  Deletes the MySQL user `racrv`.                             |


**Caution:** The deletion scripts are destructive. Review them and confirm that you no longer need the database or user before running them.

### `rdbms/dbctrl/` --- MySQL server controls

These Bash scripts manage the MySQL database server.

  |File                                   |  Description                                                        |
  |---------------------------------------|---------------------------------------------------------------------|
  |`dbstart.sh                 `          |  Starts the MySQL database server.                                  |
  |`dbstatus.sh`                          |  Checks the MySQL database server status.                           |
  |`dbstop.sh`                            |  Stops the MySQL database server.                                   |

### `rdbms/services/` --- Robot fleet database services

These Python scripts contain embedded SQL and provide application-level operations against the database.

  |File                                   |  Description                                 |
  |---------------------------------------|----------------------------------------------|
  |`robot_maintenance_history_manager.py` |  Views or inserts robot maintenance records. |
  |`robot_mission_assignment.py`          |  Assigns a mission to a robot.               |
  |`robot_mission_history_viewer.py`      |  Displays the mission history of a robot.    |
  |`robot_status_monitor.py`              |  Monitors the status of a robot.             |



## Prerequisites

The setup script is intended to install the following software:

-   MySQL database server
-   Python
-   Python-MySQL connector
-   PyCharm IDE

You may need administrator privileges to install packages or manage the MySQL service. Check the scripts for the supported operating system, package manager, and exact software versions.

## Setup and Usage

Run commands from the `rdbms/` directory unless otherwise noted. Adjust paths if you are running them from another directory.

1.  **Install the required software.**

    ``` bash
    chmod +x setup/install.sh
    ./setup/install.sh
    ```

2.  **Start MySQL and check its status.**

    ``` bash
    chmod +x dbctrl/dbstart.sh dbctrl/dbstatus.sh dbctrl/dbstop.sh
    ./dbctrl/dbstart.sh
    ./dbctrl/dbstatus.sh
    ```

3.  **Create and initialize the database.**

Review the SQL scripts, then execute them using a MySQL account with the required privileges. For example:

    ``` bash
    mysql -u <admin_user> -p < dbconfig/create_database.sql
    mysql -u <admin_user> -p < dbconfig/create_tables.sql
    mysql -u <admin_user> -p < dbconfig/create_user.sql
    mysql -u <admin_user> -p < dbconfig/populate_tables.sql
    ```

Replace `<admin_user>` with an appropriate MySQL administrative account. The exact execution order and privileges may depend on the statements in the scripts; review those statements before running them.

4.  **Run services.**

    ``` bash
    python3 services/robot_status_monitor.py
    ```
    ```bash
    python3 services/robot_mission_assignment.py
    ```
    ```bash
    python3 services/robot_mission_history_viewer.py
    ```
    ```bash
    python3 services/robot_maintenance_history_manager.py
    ```


5.  **Stop MySQL when it is no longer needed.**

    ``` bash
    ./dbctrl/dbstop.sh
    ```

## Database connection configuration

The Python services use embedded SQL. Before running them, inspect the connection configuration in each service and ensure that it matches the MySQL server configuration and the credentials created for the project (including the `racrv` user, where applicable).

Do not commit real passwords or other secrets to version control. Use an appropriate local configuration or secret-management approach for credentials.

## Removing database resources

The `dbconfig/` directory includes scripts to delete the database and its user:

-   `delete_database.sql`
-   `delete_user.sql`

These operations can permanently remove data or database access. Inspect the scripts and back up any required data before executing them.
