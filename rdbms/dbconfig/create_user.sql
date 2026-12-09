/*
 * ========================================================================
 * SQL Statement for Creating User racrv@localhost 
 * AMRFM_DB Database
 * ========================================================================
 */
CREATE USER IF NOT EXISTS 'racrv'@'localhost' IDENTIFIED BY 'mizzou';

/*
 * ========================================================================
 * SQL Statement for Granting ALL Access Control to User racrv@localhost 
 * for AMRFM_DB Database
 * ========================================================================
 */
GRANT ALL PRIVILEGES ON AMRFM_DB.* TO 'racrv'@'localhost';

