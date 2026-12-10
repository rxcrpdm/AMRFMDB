# AMR Fleet Management System --- Phase 3 RDBMS

This directory contains the relational database components for Phase 3 of the Autonomous Mobile Robot Fleet Management (AMRFM) project. It includes MySQL database setup scripts, database lifecycle controls, and Python services that interact with the database.


## Github Repository

Repository URL: `https://github.com/rxcrpdm/AMRFMDB/tree/main`

ssh based git clone handle: `git@github.com:rxcrpdm/AMRFMDB.git`

https based git clone handle: `https://github.com/rxcrpdm/AMRFMDB.git`

## Host Operating System

All the scripts and application programs have been developed and tested in Ubuntu Linux 22.04.

## Directory structure

``` text
AMRFMDB/
├── rdbms
│   ├── 3NF_schema
│   │   └── third_normal_form_schema.md
│   ├── dbconfig
│   │   ├── create_database.sql
│   │   ├── create_tables.sql
│   │   ├── create_user.sql
│   │   ├── delete_database.sql
│   │   ├── delete_tables.sql
│   │   ├── delete_user.sql
│   │   ├── depopulate_tables.sql
│   │   └── populate_tables.sql
│   ├── dbctrl
│   │   ├── dbstart.sh
│   │   ├── dbstatus.sh
│   │   └── dbstop.sh
│   ├── services
│   │   ├── robot_maintenance_history_manager.py
│   │   ├── robot_mission_assignment.py
│   │   ├── robot_mission_history_viewer.py
│   │   └── robot_status_monitor.py
│   └── setup
│       └── install.sh
└── README.md
```

## Directory and File Overview

### `AMRFMDB/rdbms/3NF_schema/` --- Schema Document For 3rd Normal Form Compliance Rationale.

  |File                                   |  Description                                                                        |
  |---------------------------------------|-------------------------------------------------------------------------------------|
  |`third_normal_form_schema.md`          | Schema Document For 3rd Normal Form Compliance Rationale.   

### `AMRFMDB/rdbms/setup/` --- Database Server, Client, Python IDE Installation

  |File                                   |  Description                                                                        |
  |---------------------------------------|-------------------------------------------------------------------------------------|
  |`install.sh`                           | Installs MySQL, Python, the Python-MySQL connector, and the PyCharm IDE.   

### `AMRFMDB/rdbms/dbconfig/` --- Database configuration

This folder contains SQL scripts for creating, initializing, and removing the MySQL database and its user.

  |File                                   |  Description                                                 |
  |---------------------------------------|--------------------------------------------------------------|
  |`create_database.sql                 ` |  Creates the `AMRFM_DB` database.                            |
  |`create_tables.sql`                    |  Creates the tables in `AMRFM_DB`.                           |
  |`create_user.sql`                      |  Creates the MySQL user `racrv` for access to `AMRFM_DB`.    |
  |`populate_tables.sql`                  |  Inserts records into the database tables.                    |
  |`delete_database.sql`                  |  Deletes the `AMRFM_DB` database.                            |
  |`delete_tables.sql`                    |  Deletes the tables in `AMRFM_DB`.                           |
  |`depopulate_tables.sql`                |  Deletes records from the database tables.                    |
  |`delete_user.sql`                      |  Deletes the MySQL user `racrv`.                             |


**Caution:** The deletion scripts are destructive. Review them and confirm that you no longer need the database or user before running them.

### `AMRFMDB/rdbms/dbctrl/` --- MySQL server controls

These Bash scripts manage the MySQL database server.

  |File                                   |  Description                                                        |
  |---------------------------------------|---------------------------------------------------------------------|
  |`dbstart.sh                 `          |  Starts the MySQL database server.                                  |
  |`dbstatus.sh`                          |  Checks the MySQL database server status.                           |
  |`dbstop.sh`                            |  Stops the MySQL database server.                                   |

### `AMRFMDB/rdbms/services/` --- Robot fleet database services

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

Run commands from the `AMRFMDB/rdbms/` directory unless otherwise noted. Adjust paths if you are running them from another directory.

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

The `AMRFMDB/rdbms/dbconfig/` directory includes scripts to delete the database, database tables and its user:

-   `depopulate_tables.sql`
-   `delete_tables.sql`
-   `delete_database.sql`
-   `delete_user.sql`

These operations can permanently remove data or database access. Inspect the scripts and back up any required data before executing them.
