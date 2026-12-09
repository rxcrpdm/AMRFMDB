
#!/bin/bash

###############################################################################
# Script Name: install_mysql_python.sh
#
# Purpose:
#   Install the software required for Python applications using embedded
#   SQL to communicate with a MySQL database server.
#
# Software:
#   1. MySQL Server
#   2. MySQL Workbench
#   3. Python 3
#   4. PyCharm IDE
#   5. Python MySQL database connectivity packages
#
# Target OS: Ubuntu / Ubuntu-based Linux distributions
#
###############################################################################

set -euo pipefail

echo "======================================================"
echo " MYSQL AND PYTHON DEVELOPMENT ENVIRONMENT INSTALLER"
echo "======================================================"

# Check Linux distribution
if ! command -v apt-get &> /dev/null; then
    echo "ERROR: This script requires an Ubuntu/Debian-based system."
    exit 1
fi

# Check sudo privileges
if [[ "$EUID" -eq 0 ]]; then
    SUDO=""
else
    SUDO="sudo"
fi

###############################################################################
# STEP 1: Update Linux package repositories
###############################################################################

echo ""
echo "STEP 1: Updating Linux packages..."

$SUDO apt-get update
$SUDO apt-get upgrade -y

###############################################################################
# STEP 2: Install MySQL Database Server
###############################################################################

echo ""
echo "STEP 2: Installing MySQL Server..."

$SUDO apt-get install -y mysql-server

# Enable and start MySQL
$SUDO systemctl enable mysql
$SUDO systemctl start mysql

echo "MySQL Server installation completed."

###############################################################################
# STEP 3: Install MySQL Workbench
###############################################################################

echo ""
echo "STEP 3: Installing MySQL Workbench..."

$SUDO apt-get install -y mysql-workbench

echo "MySQL Workbench installation completed."

###############################################################################
# STEP 4: Install Python 3 and supporting development tools
###############################################################################

echo ""
echo "STEP 4: Installing Python 3..."

$SUDO apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    build-essential \
    pkg-config \
    default-libmysqlclient-dev

echo "Python 3 installation completed."

###############################################################################
# STEP 5: Install PyCharm IDE
###############################################################################

echo ""
echo "STEP 5: Installing PyCharm IDE..."

# Install snapd if it is not already installed
if ! command -v snap &> /dev/null; then
    $SUDO apt-get install -y snapd
fi

# Install the latest stable PyCharm
$SUDO snap install pycharm --classic

echo "PyCharm installation completed."

###############################################################################
# STEP 6: Create Python virtual environment
###############################################################################

echo ""
echo "STEP 6: Creating Python virtual environment..."

VENV_DIR="$HOME/.venvs/mysql-python"

mkdir -p "$(dirname "$VENV_DIR")"

python3 -m venv "$VENV_DIR"

# Activate virtual environment
source "$VENV_DIR/bin/activate"

# Upgrade pip
python -m pip install --upgrade pip

###############################################################################
# STEP 7: Install Python MySQL database connectivity packages
###############################################################################

echo ""
echo "STEP 7: Installing Python MySQL packages..."

python -m pip install \
    mysql-connector-python \
    PyMySQL \
    SQLAlchemy \
    mysqlclient

echo "Python database packages installed successfully."

###############################################################################
# STEP 8: Verify installations
###############################################################################

echo ""
echo "STEP 8: Verifying software installations..."

echo ""
echo "MySQL Server:"
mysql --version

echo ""
echo "Python:"
python3 --version

echo ""
echo "Pip:"
python -m pip --version

echo ""
echo "MySQL Server Status:"
$SUDO systemctl status mysql --no-pager

echo ""
echo "Python Database Packages:"
python -m pip list

###############################################################################
# COMPLETION
###############################################################################

echo ""
echo "======================================================"
echo " INSTALLATION COMPLETED SUCCESSFULLY!"
echo "======================================================"

echo ""
echo "Installed software:"
echo "  1. MySQL Database Server"
echo "  2. MySQL Workbench"
echo "  3. Python 3"
echo "  4. PyCharm IDE"
echo "  5. MySQL Python Connectivity Packages"

echo ""
echo "Python Virtual Environment:"
echo "  $VENV_DIR"

echo ""
echo "To activate the Python environment in future sessions:"
echo "  source $VENV_DIR/bin/activate"

echo ""
echo "To deactivate the Python environment:"
echo "  deactivate"

echo ""
echo "To launch PyCharm:"
echo "  pycharm"

echo ""
echo "======================================================"

