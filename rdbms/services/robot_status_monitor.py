
import mysql.connector
from mysql.connector import Error


def monitor_robot_and_mission_status(connection, robot_id):
    """
    Monitor the existence, registration, status, and active mission
    of a given robot. Also retrieve navigation events associated
    with the active mission.
    """

    cursor = connection.cursor()

    try:
        # --------------------------------------------------
        # 1. Check the existence of the given robot.
        # --------------------------------------------------

        sql = """
            SELECT Robot_ID
            FROM ROBOT
            WHERE Robot_ID = %s;
        """

        cursor.execute(sql, (robot_id,))
        result = cursor.fetchone()

        if result is None:
            print("robot_id does not exist in ROBOT table")
            return

        print("robot_id exists in ROBOT table")

        # --------------------------------------------------
        # 2. Check the registration of the given robot.
        # --------------------------------------------------

        sql = """
            SELECT Robot_ID
            FROM ROBOT_REGISTRATION
            WHERE Robot_ID = %s;
        """

        cursor.execute(sql, (robot_id,))
        result = cursor.fetchone()

        if result is None:
            print("robot_id does not exist in ROBOT_REGISTRATION table")
            return

        print("robot_id exists in ROBOT_REGISTRATION table")

        # --------------------------------------------------
        # 3. Check the eligibility and availability of the robot.
        # --------------------------------------------------

        sql = """
            SELECT Status
            FROM ROBOT_STATUS
            WHERE Robot_ID = %s;
        """

        cursor.execute(sql, (robot_id,))
        robot_status_array = cursor.fetchall()

        if not robot_status_array:
            print("No robot status found.")
        else:
            print("Robot status:")
            for status in robot_status_array:
                print(status[0])

        # --------------------------------------------------
        # 4. Get all missions assigned to the given robot.
        # --------------------------------------------------

        sql = """
            SELECT Mission_ID
            FROM MISSION
            WHERE Robot_ID = %s;
        """

        cursor.execute(sql, (robot_id,))
        mission_id_array = [row[0] for row in cursor.fetchall()]

        print("\nMission IDs:", mission_id_array)

        # --------------------------------------------------
        # 5. Identify missions currently in progress.
        # --------------------------------------------------

        active_mission_id_array = []

        for mission_id in mission_id_array:

            sql = """
                SELECT Status
                FROM MISSION_STATUS
                WHERE Mission_ID = %s;
            """

            cursor.execute(sql, (mission_id,))
            mission_status_array = cursor.fetchall()

            for status in mission_status_array:
                if status[0] == 'Completed':
                    active_mission_id_array.append(mission_id)
                    break

        # --------------------------------------------------
        # 6. Check whether an active mission exists.
        # --------------------------------------------------

        if not active_mission_id_array:
            print("active_mission_id_array is empty")
            return

        print("\nActive mission IDs:", active_mission_id_array)

        # Select all the active missions.
        for active_mission_id in active_mission_id_array:
    
            print("Active Mission ID:", active_mission_id)
    
            # --------------------------------------------------
            # 7. Retrieve navigation events for the active mission.
            # --------------------------------------------------
    
            sql = """
                SELECT Event_ID
                FROM NAVIGATION_EVENT
                WHERE Mission_ID = %s
                ORDER BY Time_Stamp;
            """
    
            cursor.execute(sql, (active_mission_id,))
            event_id_array = [row[0] for row in cursor.fetchall()]
    
            print("\nNavigation Event IDs:", event_id_array)
    
            # --------------------------------------------------
            # 8. Retrieve event descriptions, timestamps,
            #    and severity levels.
            # --------------------------------------------------
    
            for event_id in event_id_array:
    
                sql = """
                    SELECT Description, Time_Stamp
                    FROM NAVIGATION_EVENT
                    WHERE Event_ID = %s;
                """
    
                cursor.execute(sql, (event_id,))
                event = cursor.fetchone()
    
                if event is not None:
                    description, timestamp = event
    
                    print("\nNavigation Event:")
                    print("Event ID:", event_id)
                    print("Description:", description)
                    print("Timestamp:", timestamp)
    
    except Error as e:
        print("Database query error:", e)

    finally:
        cursor.close()


def main():

    # --------------------------------------------------
    # MySQL database connection parameters.
    # --------------------------------------------------

    MYSQL_HOST = "localhost"
    MYSQL_PORT = 3306

    DATABASE_NAME = "AMRFM_DB"

    APP_USER = "racrv"
    APP_PASSWORD = "mizzou"

    connection = None

    try:

        # --------------------------------------------------
        # Connect to the MySQL database.
        # --------------------------------------------------

        connection = mysql.connector.connect(
            host=MYSQL_HOST,
            port=MYSQL_PORT,
            database=DATABASE_NAME,
            user=APP_USER,
            password=APP_PASSWORD
        )

        if connection.is_connected():

            print("Successfully connected to AMRFM_DB.")

            # Robot ID to be monitored.
            robot_id = 2002

            # Call the monitoring function.
            monitor_robot_and_mission_status(connection, robot_id)

    except Error as e:

        print("Error connecting to MySQL database:", e)

    finally:

        # --------------------------------------------------
        # Close the database connection.
        # --------------------------------------------------

        if connection is not None and connection.is_connected():
            connection.close()
            print("\nMySQL database connection closed.")


# --------------------------------------------------
# Main program entry point.
# --------------------------------------------------

if __name__ == "__main__":
    main()
