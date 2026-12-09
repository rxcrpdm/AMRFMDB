/*
 * ========================================================================
 * SQL Statement for Creating AMRFM_DB Database
 * AMRFM_DB is the Autonomous Mobile Robot Fleet Management Database
 * ========================================================================
 */
CREATE DATABASE IF NOT EXISTS AMRFM_DB;

/*
 * ========================================================================
 * SQL Statement to Use AMRFM_DB as the Current Database
 * ========================================================================
 */
USE AMRFM_DB;

/*
 * ========================================================================
 * SQL Statement for Creating ROBOT_TYPE Table
 * ========================================================================
 */
CREATE TABLE ROBOT_TYPE (
    Robot_Type_ID BIGINT NOT NULL UNIQUE,
    Manufacturer VARCHAR(100) NOT NULL,
    Model VARCHAR(100) NOT NULL,
    Maximum_Speed NUMERIC(8,2) NOT NULL,
    Payload_Capacity NUMERIC(10,2) NOT NULL,

    CONSTRAINT PK_ROBOT_TYPE
        PRIMARY KEY (Robot_Type_ID),

    CONSTRAINT CHK_MAXIMUM_SPEED
        CHECK (Maximum_Speed >= 0),

    CONSTRAINT CHK_PAYLOAD_CAPACITY
        CHECK (Payload_Capacity >= 0)
);

/*
 * ========================================================================
 * SQL Statement for Creating ROBOT Table
 * ========================================================================
 */
CREATE TABLE ROBOT (
    Robot_ID BIGINT NOT NULL UNIQUE,
    Robot_Type_ID BIGINT NOT NULL,
    Robot_Name VARCHAR(100) NOT NULL,
    Major_Version INTEGER NOT NULL,
    Minor_Version INTEGER NOT NULL,
    Installation_Date DATE NOT NULL,

    CONSTRAINT PK_ROBOT
        PRIMARY KEY (Robot_ID),

    CONSTRAINT FK_ROBOT_ROBOT_TYPE
        FOREIGN KEY (Robot_Type_ID)
        REFERENCES ROBOT_TYPE (Robot_Type_ID),

    CONSTRAINT CHK_MAJOR_VERSION
        CHECK (Major_Version >= 0),

    CONSTRAINT CHK_MINOR_VERSION
        CHECK (Minor_Version >= 0)
);

/*
 * ========================================================================
 * SQL Statement for Creating ROBOT_REGISTRATION Table
 * ========================================================================
 */
 
CREATE TABLE ROBOT_REGISTRATION (
    Registration_ID BIGINT NOT NULL UNIQUE,
    Robot_ID BIGINT NOT NULL UNIQUE,
    Registration_Number VARCHAR(50) NOT NULL UNIQUE,
    Registration_Date DATE NOT NULL,
    Expiry_Date DATE NOT NULL,
    Registration_Status VARCHAR(20) NOT NULL,

    CONSTRAINT PK_ROBOT_REGISTRATION
        PRIMARY KEY (Registration_ID),

    CONSTRAINT FK_ROBOT_REGISTRATION_ROBOT
        FOREIGN KEY (Robot_ID)
        REFERENCES ROBOT (Robot_ID),

    CONSTRAINT CHK_EXPIRY_DATE
        CHECK (Expiry_Date >= Registration_Date),

    CONSTRAINT CHK_REGISTRATION_STATUS
        CHECK (Registration_Status IN ('Active', 'Expired', 'Suspended'))
);

/*
 * ========================================================================
 * SQL Statement for Creating SENSOR Table
 * ========================================================================
 */
CREATE TABLE SENSOR (
    Sensor_ID BIGINT NOT NULL UNIQUE,
    Robot_ID BIGINT NOT NULL,
    Sensor_Type VARCHAR(50) NOT NULL,
    Manufacturer VARCHAR(100) NOT NULL,
    Model VARCHAR(100) NOT NULL,

    CONSTRAINT PK_SENSOR
        PRIMARY KEY (Sensor_ID),

    CONSTRAINT FK_SENSOR_ROBOT
        FOREIGN KEY (Robot_ID)
        REFERENCES ROBOT (Robot_ID)
);

/*
 * ========================================================================
 * SQL Statement for Creating MAP Table
 * ========================================================================
 */
CREATE TABLE MAP (
    Map_ID BIGINT NOT NULL UNIQUE,
    Map_Name VARCHAR(100) NOT NULL,
    Map_Version VARCHAR(30) NOT NULL,
    Resolution NUMERIC(10,5) NOT NULL,
    Model VARCHAR(100) NULL,
    Coordinate_Frame VARCHAR(50) NOT NULL,

    CONSTRAINT PK_MAP
        PRIMARY KEY (Map_ID),

    CONSTRAINT UQ_MAP_NAME_VERSION
        UNIQUE (Map_Name, Map_Version),

    CONSTRAINT CHK_MAP_RESOLUTION
        CHECK (Resolution > 0)
);

/*
 * ========================================================================
 * SQL Statement for Creating WAYPOINT Table
 * ========================================================================
 */
CREATE TABLE WAYPOINT (
    Waypoint_ID BIGINT NOT NULL UNIQUE,
    Map_ID BIGINT NOT NULL,
    Waypoint_Name VARCHAR(100) NOT NULL,
    X_Position NUMERIC(12,4) NOT NULL,
    Y_Position NUMERIC(12,4) NOT NULL,
    Orientation NUMERIC(9,6) NOT NULL,
    Waypoint_Type VARCHAR(50) NOT NULL,

    CONSTRAINT PK_WAYPOINT
        PRIMARY KEY (Waypoint_ID),

    CONSTRAINT FK_WAYPOINT_MAP
        FOREIGN KEY (Map_ID)
        REFERENCES MAP (Map_ID),

    CONSTRAINT CHK_WAYPOINT_ORIENTATION
        CHECK (
            Orientation >= 0
            AND Orientation < 6.283185
        )
);

/*
 * ========================================================================
 * SQL Statement for Creating MISSION Table
 * ========================================================================
 */
CREATE TABLE MISSION (
    Mission_ID BIGINT NOT NULL UNIQUE,
    Robot_ID BIGINT NOT NULL,
    Mission_Type VARCHAR(50) NOT NULL,
    Priority INTEGER NOT NULL,
    Start_Time TIMESTAMP NOT NULL,
    End_Time TIMESTAMP NULL,

    CONSTRAINT PK_MISSION
        PRIMARY KEY (Mission_ID),

    CONSTRAINT FK_MISSION_ROBOT
        FOREIGN KEY (Robot_ID)
        REFERENCES ROBOT (Robot_ID),

    CONSTRAINT CHK_MISSION_PRIORITY
        CHECK (Priority >= 0),

    CONSTRAINT CHK_MISSION_END_TIME
        CHECK (
            End_Time IS NULL
            OR End_Time >= Start_Time
        )
);

/*
 * ========================================================================
 * SQL Statement for Creating MISSION_WAYPOINT Table
 * ========================================================================
 */
CREATE TABLE MISSION_WAYPOINT (
    Mission_ID BIGINT NOT NULL,
    Waypoint_ID BIGINT NOT NULL,

    CONSTRAINT PK_MISSION_WAYPOINT
        PRIMARY KEY (Mission_ID, Waypoint_ID),

    CONSTRAINT FK_MISSION_WAYPOINT_MISSION
        FOREIGN KEY (Mission_ID)
        REFERENCES MISSION (Mission_ID)
        ON DELETE CASCADE,

    CONSTRAINT FK_MISSION_WAYPOINT_WAYPOINT
        FOREIGN KEY (Waypoint_ID)
        REFERENCES WAYPOINT (Waypoint_ID)
);

/*
 * ========================================================================
 * SQL Statement for Creating NAVIGATION_EVENT Table
 * ========================================================================
 */
CREATE TABLE NAVIGATION_EVENT (
    Event_ID BIGINT NOT NULL UNIQUE,
    Mission_ID BIGINT NOT NULL,
    Time_Stamp TIMESTAMP NOT NULL,
    Event_Type VARCHAR(50) NOT NULL,
    Start_Time TIMESTAMP NULL,
    Description TEXT NOT NULL,
    Severity VARCHAR(20) NOT NULL,

    CONSTRAINT PK_NAVIGATION_EVENT
        PRIMARY KEY (Event_ID),

    CONSTRAINT FK_NAVIGATION_EVENT_MISSION
        FOREIGN KEY (Mission_ID)
        REFERENCES MISSION (Mission_ID),

    CONSTRAINT CHK_NAVIGATION_EVENT_SEVERITY
        CHECK (
            Severity IN (
                'Low',
                'Medium',
                'High',
                'Critical'
            )
        ),

    CONSTRAINT CHK_NAVIGATION_EVENT_START_TIME
        CHECK (
            Start_Time IS NULL
            OR Start_Time <= Time_Stamp
        )
);

/*
 * ========================================================================
 * SQL Statement for Creating ROBOT_STATUS Table
 * ========================================================================
 */
CREATE TABLE ROBOT_STATUS (
    Robot_ID BIGINT NOT NULL,
    Status VARCHAR(30) NOT NULL,

    CONSTRAINT PK_ROBOT_STATUS
        PRIMARY KEY (Robot_ID, Status),

    CONSTRAINT FK_ROBOT_STATUS_ROBOT
        FOREIGN KEY (Robot_ID)
        REFERENCES ROBOT (Robot_ID)
        ON DELETE CASCADE
);

/*
 * ========================================================================
 * SQL Statement for Creating SENSOR_STATUS Table
 * ========================================================================
 */
CREATE TABLE SENSOR_STATUS (
    Sensor_ID BIGINT NOT NULL,
    Status VARCHAR(30) NOT NULL,

    CONSTRAINT PK_SENSOR_STATUS
        PRIMARY KEY (Sensor_ID, Status),

    CONSTRAINT FK_SENSOR_STATUS_SENSOR
        FOREIGN KEY (Sensor_ID)
        REFERENCES SENSOR (Sensor_ID)
        ON DELETE CASCADE,
        
    CONSTRAINT CHK_SENSOR_STATUS
        CHECK (
            Status IN (
                'Active',
                'Inactive',
                'Faulty',
                'Calibrating',
                'Maintenance',
                'Offline',
                'Degraded'
            )
        )
);

/*
 * ========================================================================
 * SQL Statement for Creating MISSION_STATUS Table
 * ========================================================================
 */
CREATE TABLE MISSION_STATUS (
    Mission_ID BIGINT NOT NULL,
    Status VARCHAR(30) NOT NULL,

    CONSTRAINT PK_MISSION_STATUS
        PRIMARY KEY (Mission_ID, Status),

    CONSTRAINT FK_MISSION_STATUS_MISSION
        FOREIGN KEY (Mission_ID)
        REFERENCES MISSION (Mission_ID)
        ON DELETE CASCADE
);

/*
 * ========================================================================
 * SQL Statement for Creating MAINTENANCE_HISTORY Table
 * ========================================================================
 */
CREATE TABLE MAINTENANCE_HISTORY (
    Robot_ID BIGINT NOT NULL,
    Sequence_Number INTEGER NOT NULL,
    Maintenance_Date DATE NOT NULL,
    Maintenance_Type VARCHAR(50) NOT NULL,
    Description TEXT NOT NULL,
    Technician VARCHAR(100) NOT NULL,
    Cost NUMERIC(12,2) NOT NULL,
    Next_Service_Date DATE NULL,

    CONSTRAINT PK_MAINTENANCE_HISTORY
        PRIMARY KEY (Robot_ID, Sequence_Number),

    CONSTRAINT FK_MAINTENANCE_HISTORY_ROBOT
        FOREIGN KEY (Robot_ID)
        REFERENCES ROBOT (Robot_ID)
        ON DELETE CASCADE,

    CONSTRAINT CHK_MAINTENANCE_SEQUENCE_NUMBER
        CHECK (Sequence_Number > 0),

    CONSTRAINT CHK_MAINTENANCE_COST
        CHECK (Cost >= 0),

    CONSTRAINT CHK_NEXT_SERVICE_DATE
        CHECK (
            Next_Service_Date IS NULL
            OR Next_Service_Date >= Maintenance_Date
        )
);
