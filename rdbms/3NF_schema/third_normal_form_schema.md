# Third Normal Form (3NF) Justification of the Relational Database Schemas
The relational database schemas are designed to satisfy Third Normal Form (3NF) by eliminating partial and transitive dependencies, minimising data redundancy, and ensuring that non-key attributes depend on candidate keys. The following bullet points explain the 3NF compliance of each relation.

## General 3NF Compliance Criteria
The database schema satisfies the fundamental principles of Third Normal Form through the following design characteristics:
- Atomic attributes (1NF): Each column stores a single value, and multivalued information, such as robot, sensor, and mission statuses, is separated into dedicated relations.
- Full functional dependency (2NF): Non-key attributes depend on the entire primary key. Composite-key relations are appropriately structured to avoid partial dependencies.
- No transitive dependencies (3NF): Non-key attributes describe the entity identified by their candidate key rather than depending on other non-key attributes.
- Appropriate primary and candidate keys: Primary keys uniquely identify records, while additional unique constraints establish alternative candidate keys where required.
- Foreign key relationships: Related entities reference one another without unnecessarily duplicating descriptive information.
- Reduced data redundancy: Separating robot types, robots, sensors, maps, waypoints, missions, events, registrations, statuses, and maintenance records minimises repeated data.
- Improved data integrity: Primary keys, foreign keys, unique constraints, and check constraints enforce entity integrity, referential integrity, uniqueness, and business rules.

## ROBOT_TYPE
- Primary key: Robot_Type_ID.
- All non-key attributes (Manufacturer, Model, Maximum_Speed, Payload_Capacity) are fully functionally dependent on Robot_Type_ID.
- No partial dependencies exist because the primary key consists of a single attribute.
- No transitive dependencies exist between non-key attributes.
- Robot type specifications are stored independently, avoiding duplication across individual robot records.
- 3NF justification: Every non-key attribute depends directly on the candidate key, with no partial or transitive dependencies.

## ROBOT
- Primary key: Robot_ID.
- All non-key attributes (Robot_Type_ID, Robot_Name, Major_Version, Minor_Version, Installation_Date) depend directly on Robot_ID.
- No partial dependencies are possible because the primary key consists of a single attribute.
- Robot_Type_ID is a foreign key referencing ROBOT_TYPE, avoiding duplication of manufacturer, model, and technical specifications.
- Robot-specific information is maintained independently of robot type information.
- 3NF justification: All non-key attributes are fully functionally dependent on the primary key, without transitive dependencies within the relation.

## ROBOT_REGISTRATION
- Primary key: Registration_ID.
- Additional unique keys: Robot_ID and Registration_Number.
- Registration attributes (Registration_Date, Expiry_Date, Registration_Status) depend directly on the registration identifier.
- Robot_ID references ROBOT, avoiding duplication of robot information.
- No partial dependencies exist because the primary key is a single attribute.
- Registration information is maintained independently of robot descriptive information.
- 3NF justification: All non-key attributes depend on candidate keys, with no partial or transitive dependencies.

## SENSOR
- Primary key: Sensor_ID.
- All non-key attributes (Robot_ID, Sensor_Type, Manufacturer, Model) depend directly on Sensor_ID.
- No partial dependencies exist because the primary key consists of a single attribute.
- Robot_ID is a foreign key referencing ROBOT, avoiding duplication of robot information.
- Sensor-specific information is separated from the information describing the associated robot.
- 3NF justification: Every non-key attribute depends directly on the primary key, without partial or transitive dependencies.

## MAP
- Primary key: Map_ID.
- Additional candidate key: (Map_Name, Map_Version), enforced through a composite unique constraint.
- All non-key attributes (Map_Name, Map_Version, Resolution, Model, Coordinate_Frame) depend on the map identifier.
- The combination of map name and version also uniquely identifies a map record.
- No partial dependencies exist on the single-attribute primary key, and no transitive dependencies exist among the non-key attributes.
- 3NF justification: The relation satisfies 3NF because its non-key attributes depend on candidate keys rather than on other non-key attributes.

## WAYPOINT
- Primary key: Waypoint_ID.
- All non-key attributes (Map_ID, Waypoint_Name, X_Position, Y_Position, Orientation, Waypoint_Type) depend directly on Waypoint_ID.
- No partial dependencies exist because the primary key is a single attribute.
- Map_ID is a foreign key referencing MAP, avoiding duplication of map information.
- Waypoint-specific coordinates and navigation properties are stored separately from map details.
- 3NF justification: All non-key attributes depend directly on the primary key, with no partial or transitive dependencies.

## MISSION
- Primary key: Mission_ID.
- All non-key attributes (Robot_ID, Mission_Type, Priority, Start_Time, End_Time) depend directly on Mission_ID.
- No partial dependencies exist because the primary key consists of a single attribute.
- Robot_ID is a foreign key referencing ROBOT, avoiding duplication of robot information.
- Mission-specific operational details are maintained independently of robot descriptive information.
- 3NF justification: All non-key attributes are fully functionally dependent on the primary key, without transitive dependencies.

## MISSION_WAYPOINT
- Composite primary key: (Mission_ID, Waypoint_ID).
- Both attributes are foreign keys referencing MISSION and WAYPOINT, respectively.
- The relation contains only primary key attributes and no non-key attributes.
- The composite key uniquely identifies each mission-to-waypoint association.
- No partial or transitive dependencies can arise from non-key attributes because none exist.
- 3NF justification: The relation satisfies 3NF because it contains only attributes forming its composite candidate key and introduces no non-key dependencies.

## NAVIGATION_EVENT
- Primary key: Event_ID.
- All non-key attributes (Mission_ID, Time_Stamp, Event_Type, Start_Time, Description, Severity) depend directly on Event_ID.
- No partial dependencies exist because the primary key consists of a single attribute.
- Mission_ID is a foreign key referencing MISSION, avoiding duplication of mission information.
- Event-specific information is maintained independently of mission details.
- 3NF justification: All non-key attributes depend directly on the primary key, with no partial or transitive dependencies.

## ROBOT_STATUS
- Composite primary key: (Robot_ID, Status).
- Robot_ID is a foreign key referencing ROBOT.
- The relation contains only primary key attributes and no non-key attributes.
- The composite key prevents duplicate status associations for the same robot.
- Multiple status values can be associated with an individual robot without storing repeating groups in the ROBOT relation.
- 3NF justification: The relation contains no non-key attributes that could introduce partial or transitive dependencies.

## SENSOR_STATUS
- Composite primary key: (Sensor_ID, Status).
- Sensor_ID is a foreign key referencing SENSOR.
- The relation contains only primary key attributes and no non-key attributes.
- The composite key ensures that each sensor-status association is unique.
- Multiple status values can be represented without introducing multivalued attributes into the SENSOR relation.
- 3NF justification: The relation contains no non-key attributes and therefore has no partial or transitive dependencies.

## MISSION_STATUS
- Composite primary key: (Mission_ID, Status).
- Mission_ID is a foreign key referencing MISSION.
- The relation contains only primary key attributes and no non-key attributes.
- The composite key prevents duplicate status associations for the same mission.
- Multiple mission statuses can be represented without storing repeating groups in the MISSION relation.
- 3NF justification: The relation contains no non-key attributes that could introduce partial or transitive dependencies.

## MAINTENANCE_HISTORY
- Composite primary key: (Robot_ID, Sequence_Number).
- All non-key attributes (Maintenance_Date, Maintenance_Type, Description, Technician, Cost, Next_Service_Date) depend on the entire composite primary key.
- Neither Robot_ID nor Sequence_Number alone uniquely identifies a maintenance record; both are required to identify a particular maintenance activity.
- No partial dependencies exist because all maintenance-specific attributes depend on the complete composite key.
- No transitive dependencies exist among the non-key attributes.
- Robot_ID is a foreign key referencing ROBOT, avoiding duplication of robot descriptive information.
- 3NF justification: All non-key attributes are fully functionally dependent on the entire composite primary key, without partial or transitive dependencies.
