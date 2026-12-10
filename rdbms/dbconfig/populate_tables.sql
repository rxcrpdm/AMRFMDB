/*
 * ========================================================================
 * SQL Statement to Set AMRFM_DB as the Current Database
 * ========================================================================
 */
USE AMRFM_DB;


/*
 * ========================================================================
 * SQL Statement for Inserting Into ROBOT_TYPE Table
 * ========================================================================
 */
INSERT INTO ROBOT_TYPE
    (Robot_Type_ID, Manufacturer, Model, Maximum_Speed, Payload_Capacity)
VALUES
    (1001, 'Boston Dynamics', 'Spot', 1.60, 14.00);

INSERT INTO ROBOT_TYPE
    (Robot_Type_ID, Manufacturer, Model, Maximum_Speed, Payload_Capacity)
VALUES
    (1002, 'Universal Robots', 'UR10e', 1.00, 12.50);

/*
 * ========================================================================
 * SQL Statement for Inserting Into ROBOT Table
 * ========================================================================
 */
INSERT INTO ROBOT
    (Robot_ID, Robot_Type_ID, Robot_Name, Major_Version, Minor_Version, Installation_Date)
VALUES
    (2001, 1001, 'Warehouse_Scout_01', 2, 1, '2025-03-15');

INSERT INTO ROBOT
    (Robot_ID, Robot_Type_ID, Robot_Name, Major_Version, Minor_Version, Installation_Date)
VALUES
    (2002, 1001, 'Inspection_Rover_01', 2, 3, '2025-06-20');

INSERT INTO ROBOT
    (Robot_ID, Robot_Type_ID, Robot_Name, Major_Version, Minor_Version, Installation_Date)
VALUES
    (2003, 1002, 'Assembly_Assistant_01', 1, 5, '2025-08-10');

INSERT INTO ROBOT
    (Robot_ID, Robot_Type_ID, Robot_Name, Major_Version, Minor_Version, Installation_Date)
VALUES
    (2004, 1002, 'Precision_Handler_01', 1, 2, '2025-10-05');
    
/*
 * ========================================================================
 * SQL Statement for Inserting Into ROBOT_REGISTRATION Table
 * ========================================================================
 */
 
INSERT INTO ROBOT_REGISTRATION
    (Registration_ID, Robot_ID, Registration_Number,
     Registration_Date, Expiry_Date, Registration_Status)
VALUES
    (1, 2001, 'REG-2025-0001',
     '2025-03-15', '2026-03-14', 'Expired');

INSERT INTO ROBOT_REGISTRATION
    (Registration_ID, Robot_ID, Registration_Number,
     Registration_Date, Expiry_Date, Registration_Status)
VALUES
    (2, 2002, 'REG-2025-0002',
     '2025-06-20', '2026-06-19', 'Expired');

INSERT INTO ROBOT_REGISTRATION
    (Registration_ID, Robot_ID, Registration_Number,
     Registration_Date, Expiry_Date, Registration_Status)
VALUES
    (3, 2003, 'REG-2025-0003',
     '2025-08-10', '2027-08-09', 'Active');

INSERT INTO ROBOT_REGISTRATION
    (Registration_ID, Robot_ID, Registration_Number,
     Registration_Date, Expiry_Date, Registration_Status)
VALUES
    (4, 2004, 'REG-2025-0004',
     '2025-10-05', '2027-10-04', 'Active');

/*
 * ========================================================================
 * SQL Statement for Inserting Into SENSOR Table
 * ========================================================================
 */
INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23456, 2001, 'LiDAR', 'Velodyne', 'Puck Lite');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23457, 2001, 'IMU', 'Bosch', 'BMI088');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23458, 2002, 'Depth Camera', 'Intel', 'RealSense D435');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23459, 2002, 'Ultrasonic', 'MaxBotix', 'MB1242');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23460, 2003, 'Force Torque', 'ATI Industrial Automation', 'Mini45');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23461, 2003, 'Proximity', 'SICK', 'IME12-04BPSZC0S');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23462, 2004, 'Vision Camera', 'Basler', 'ace acA1920-40um');

INSERT INTO SENSOR
    (Sensor_ID, Robot_ID, Sensor_Type, Manufacturer, Model)
VALUES
    (23463, 2004, 'Temperature', 'Texas Instruments', 'TMP117');

/*
 * ========================================================================
 * SQL Statement for Inserting Into MAP Table
 * ========================================================================
 */
INSERT INTO MAP
    (Map_ID, Map_Name, Map_Version, Resolution, Model, Coordinate_Frame)
VALUES
    (3001, 'Warehouse_Floor_Map', 'v1.0', 0.05000, 'Occupancy Grid Map', 'map');

INSERT INTO MAP
    (Map_ID, Map_Name, Map_Version, Resolution, Model, Coordinate_Frame)
VALUES
    (3002, 'Manufacturing_Floor_Map', 'v2.1', 0.02500, '3D Point Cloud Map', 'world');

/*
 * ========================================================================
 * SQL Statement for Inserting Into WAYPOINT Table
 * ========================================================================
 */
INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2001, 3001, 'Warehouse_Entrance', 10.0000, 5.0000, 0.000000, 'Entrance');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2002, 3001, 'Storage_Area_A', 25.5000, 12.0000, 1.570796, 'Storage');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2003, 3001, 'Loading_Dock_01', 40.0000, 8.5000, 3.141593, 'Loading');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2004, 3001, 'Charging_Station_01', 15.0000, 30.0000, 4.712389, 'Charging');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2005, 3001, 'Inspection_Point_01', 35.0000, 25.0000, 0.785398, 'Inspection');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2006, 3002, 'Production_Entrance', 5.0000, 10.0000, 0.000000, 'Entrance');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2007, 3002, 'Assembly_Station_A', 20.0000, 15.0000, 1.570796, 'Assembly');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2008, 3002, 'Quality_Control_01', 35.0000, 20.0000, 3.141593, 'Inspection');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2009, 3002, 'Material_Transfer_01', 45.0000, 35.0000, 4.712389, 'Material_Transfer');

INSERT INTO WAYPOINT
    (Waypoint_ID, Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type)
VALUES
    (2010, 3002, 'Robot_Parking_Area', 12.5000, 40.0000, 5.497787, 'Parking');
    
/*
 * ========================================================================
 * SQL Statement for Inserting Into MISSION Table
 * ========================================================================
 */
INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100001, 2001, 'Inventory_Scanning', 2, '2026-11-20 08:00:00+00:00', '2026-11-20 09:15:00+00:00');

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100002, 2001, 'Warehouse_Patrol', 1, '2026-11-25 10:00:00+00:00', NULL);

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100003, 2002, 'Equipment_Inspection', 3, '2026-11-21 07:30:00+00:00', '2026-11-21 08:45:00+00:00');

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100004, 2002, 'Obstacle_Detection', 4, '2026-11-26 09:00:00+00:00', NULL);

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100005, 2003, 'Assembly_Operation', 5, '2026-11-22 06:00:00+00:00', '2026-11-22 08:30:00+00:00');

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100006, 2003, 'Material_Handling', 3, '2026-11-26 11:00:00+00:00', NULL);

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100007, 2004, 'Precision_Inspection', 4, '2026-11-23 13:00:00+00:00', '2026-11-23 14:20:00+00:00');

INSERT INTO MISSION
    (Mission_ID, Robot_ID, Mission_Type, Priority, Start_Time, End_Time)
VALUES
    (100008, 2004, 'Automated_Parking', 2, '2026-11-26 12:30:00+00:00', NULL);
    
/*
 * ========================================================================
 * SQL Statement for Inserting Into MISSION_WAYPOINT Table
 * ========================================================================
 */
INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100001, 2006);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100001, 2001);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100001, 2007);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100001, 2002);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100001, 2003);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100003, 2010);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100003, 2004);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100003, 2005);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100003, 2008);

INSERT INTO MISSION_WAYPOINT
    (Mission_ID, Waypoint_ID)
VALUES
    (100003, 2009);

/*
 * ========================================================================
 * SQL Statement for Inserting Into NAVIGATION_EVENT Table
 * ========================================================================
 */
INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2006101, 100001, '2026-11-20 08:05:00+00:00',
     'Waypoint_Reached', '2026-11-20 08:04:30+00:00',
     'Robot successfully reached the production entrance waypoint and initialized its navigation sequence.',
     'Low');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2001102, 100001, '2026-11-20 08:15:00+00:00',
     'Obstacle_Detected', '2026-11-20 08:14:20+00:00',
     'LiDAR sensor detected an unexpected obstacle along the planned navigation path. The robot adjusted its trajectory.',
     'Medium');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2007103, 100001, '2026-11-20 08:25:00+00:00',
     'Localization_Update', '2026-11-20 08:24:00+00:00',
     'Robot successfully recalculated its position using onboard localization sensors and updated the navigation coordinates.',
     'Low');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2002104, 100001, '2026-11-20 08:40:00+00:00',
     'Path_Recalculated', '2026-11-20 08:38:30+00:00',
     'The navigation system generated an alternative route after detecting a temporary obstruction in the warehouse aisle.',
     'Medium');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2003105, 100001, '2026-11-20 09:10:00+00:00',
     'Mission_Completed', '2026-11-20 09:09:00+00:00',
     'Robot completed the inventory scanning mission and successfully returned to its designated waypoint.',
     'Low');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2010106, 100003, '2026-11-21 07:35:00+00:00',
     'Waypoint_Reached', '2026-11-21 07:34:00+00:00',
     'Robot reached the designated inspection waypoint and began the equipment inspection sequence.',
     'Low');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2004107, 100003, '2026-11-21 07:50:00+00:00',
     'Sensor_Anomaly', '2026-11-21 07:48:30+00:00',
     'An onboard proximity sensor reported inconsistent distance measurements during equipment inspection.',
     'High');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2005108, 100003, '2026-11-21 08:00:00+00:00',
     'Navigation_Recovery', '2026-11-21 07:58:00+00:00',
     'Robot successfully recovered its navigation state after temporarily losing localization accuracy near the inspection area.',
     'Medium');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2008109, 100003, '2026-11-21 08:20:00+00:00',
     'Safety_Stop', '2026-11-21 08:19:30+00:00',
     'Robot initiated a controlled safety stop after detecting an unexpected object within its restricted operating zone.',
     'Critical');

INSERT INTO NAVIGATION_EVENT
    (Event_ID, Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity)
VALUES
    (2009110, 100003, '2026-11-21 08:40:00+00:00',
     'Mission_Completed', '2026-11-21 08:39:00+00:00',
     'Equipment inspection was completed successfully after the navigation system restored normal operating conditions.',
     'Low');
/*
 * ========================================================================
 * SQL Statement for Inserting Into ROBOT_STATUS Table
 * ========================================================================
 */
INSERT INTO ROBOT_STATUS
    (Robot_ID, Status)
VALUES
    (2001, 'Navigating');

INSERT INTO ROBOT_STATUS
    (Robot_ID, Status)
VALUES
    (2002, 'Navigating');

INSERT INTO ROBOT_STATUS
    (Robot_ID, Status)
VALUES
    (2003, 'Navigating');

INSERT INTO ROBOT_STATUS
    (Robot_ID, Status)
VALUES
    (2004, 'Navigating');
    
/*
 * ========================================================================
 * SQL Statement for Inserting Into SENSOR_STATUS Table
 * ========================================================================
 */
INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23456, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23457, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23458, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23459, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23460, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23461, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23462, 'Active');

INSERT INTO SENSOR_STATUS
    (Sensor_ID, Status)
VALUES
    (23463, 'Active');

/*
 * ========================================================================
 * SQL Statement for Inserting Into MISSION_STATUS Table
 * ========================================================================
 */
INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100001, 'Completed');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100002, 'In_Progress');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100003, 'Completed');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100004, 'In_Progress');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100005, 'Completed');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100006, 'In_Progress');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100007, 'Completed');

INSERT INTO MISSION_STATUS
    (Mission_ID, Status)
VALUES
    (100008, 'In_Progress');

/*
 * ========================================================================
 * SQL Statement for Inserting Into MAINTENANCE_HISTORY Table
 * ========================================================================
 */
INSERT INTO MAINTENANCE_HISTORY
(Robot_ID, Sequence_Number, Maintenance_Date, Maintenance_Type, Description, Technician, Cost, Next_Service_Date)
VALUES
(2001, 1, '2026-02-15', 'Preventive Maintenance',
 'Performed routine inspection of drive motors, checked battery health, lubricated joints, and tested LiDAR sensor calibration.',
 'Michael Anderson', 450.00, '2026-08-15');
 
INSERT INTO MAINTENANCE_HISTORY
(Robot_ID, Sequence_Number, Maintenance_Date, Maintenance_Type, Description, Technician, Cost, Next_Service_Date)
VALUES
(2002, 1, '2026-03-10', 'Sensor Maintenance',
 'Inspected and recalibrated the depth camera, cleaned sensor lenses, and tested ultrasonic sensor functionality.',
 'Sarah Mitchell', 325.50, '2026-09-10');
 
INSERT INTO MAINTENANCE_HISTORY
(Robot_ID, Sequence_Number, Maintenance_Date, Maintenance_Type, Description, Technician, Cost, Next_Service_Date)
VALUES
(2003, 1, '2026-04-05', 'Mechanical Repair',
 'Inspected robotic arm joints, replaced a worn actuator component, and tested force-torque sensor accuracy.',
 'Daniel Roberts', 780.00, '2026-10-05');
 
INSERT INTO MAINTENANCE_HISTORY
(Robot_ID, Sequence_Number, Maintenance_Date, Maintenance_Type, Description, Technician, Cost, Next_Service_Date)
VALUES
(2004, 1, '2026-05-20', 'Electrical Maintenance',
 'Inspected electrical connections, tested vision camera operation, checked temperature sensor readings, and verified controller performance.',
 'Emily Thompson', 560.75, '2026-11-20');


