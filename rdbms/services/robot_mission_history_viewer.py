import mysql.connector
from mysql.connector import Error


# ==========================================================
# Function: view_mission_history(robot_id)
# Description:
#   Retrieves and displays the mission history of a robot,
#   including mission IDs, waypoint IDs, and waypoint names.
# ==========================================================

def view_mission_history(cursor, robot_id):

    # Placeholder for (mission_id, waypoint_id, waypoint_name)
    mission_history = []

    # ------------------------------------------------------
    # Step 1: Check whether the robot exists in ROBOT table
    # ------------------------------------------------------

    sql = """
        SELECT Robot_ID
        FROM ROBOT
        WHERE Robot_ID = %s
    """

    cursor.execute(sql, (robot_id,))
    result = cursor.fetchone()

    if result is None:
        print("Error: robot_id does not exist in ROBOT table")
        return

    else:
        print("robot_id exists in ROBOT table")

    # ------------------------------------------------------
    # Step 2: Check whether the robot is registered
    # ------------------------------------------------------

    sql = """
        SELECT Robot_ID
        FROM ROBOT_REGISTRATION
        WHERE Robot_ID = %s
    """

    cursor.execute(sql, (robot_id,))
    result = cursor.fetchone()

    if result is None:
        print("Error: robot_id does not exist in ROBOT_REGISTRATION table")
        return

    else:
        print("robot_id exists in ROBOT_REGISTRATION table")

    # ------------------------------------------------------
    # Step 3: Get all mission IDs assigned to the robot
    # ------------------------------------------------------

    sql = """
        SELECT Mission_ID, Start_Time, End_Time
        FROM MISSION
        WHERE Robot_ID = %s
        ORDER BY Start_Time
    """

    cursor.execute(sql, (robot_id,))
    mission_id_array = cursor.fetchall()

    # ------------------------------------------------------
    # Step 4: Process each mission
    # ------------------------------------------------------

    for mission in mission_id_array:

        mission_id = mission[0]
        start_time = mission[1]
        end_time = mission[2]

        print("\nMission ID:", mission_id)
        print("Start Time:", start_time)
        print("End Time:", end_time)

        # Get all waypoint IDs associated with this mission
        sql = """
            SELECT Waypoint_ID
            FROM MISSION_WAYPOINT
            WHERE Mission_ID = %s
            ORDER BY Waypoint_ID
        """

        cursor.execute(sql, (mission_id,))
        waypoint_id_array = cursor.fetchall()

        # --------------------------------------------------
        # Step 5: Get waypoint names for each waypoint ID
        # --------------------------------------------------

        for waypoint in waypoint_id_array:

            waypoint_id = waypoint[0]

            sql = """
                SELECT Waypoint_Name
                FROM WAYPOINT
                WHERE Waypoint_ID = %s
            """

            cursor.execute(sql, (waypoint_id,))
            result = cursor.fetchone()

            if result is not None:

                waypoint_name = result[0]

                # Create mission_point tuple
                mission_point = (
                    mission_id,
                    waypoint_id,
                    waypoint_name
                )

                # Add tuple to mission_history
                mission_history.append(mission_point)

    # ------------------------------------------------------
    # Step 6: Display mission history
    # ------------------------------------------------------

    print("\n==============================================")
    print("MISSION HISTORY FOR ROBOT:", robot_id)
    print("==============================================")

    if not mission_history:
        print("No mission history found for this robot.")
    else:

        print("{:<15} {:<15} {:<30}".format(
            "Mission ID",
            "Waypoint ID",
            "Waypoint Name"
        ))

        print("-" * 60)

        for mission_point in mission_history:

            print("{:<15} {:<15} {:<30}".format(
                mission_point[0],
                mission_point[1],
                mission_point[2]
            ))


# ==========================================================
# Function: main()
# Description:
#   Establishes a connection to the MySQL database and
#   invokes view_mission_history().
# ==========================================================

def main():

    MYSQL_HOST = "localhost"
    MYSQL_PORT = 3306

    DATABASE_NAME = "AMRFM_DB"

    APP_USER = "racrv"
    APP_PASSWORD = "mizzou"

    connection = None
    cursor = None

    try:

        # Connect to MySQL database
        connection = mysql.connector.connect(
            host=MYSQL_HOST,
            port=MYSQL_PORT,
            database=DATABASE_NAME,
            user=APP_USER,
            password=APP_PASSWORD
        )

        if connection.is_connected():

            print("Successfully connected to AMRFM_DB")

            # Create database cursor
            cursor = connection.cursor()

            # Robot ID whose mission history is requested
            robot_id = 2001

            # Invoke view_mission_history()
            view_mission_history(cursor, robot_id)

    except Error as e:

        print("MySQL Error:", e)

    finally:

        # Close cursor
        if cursor is not None:
            cursor.close()

        # Close database connection
        if connection is not None and connection.is_connected():
            connection.close()
            print("\nMySQL database connection closed.")


# ==========================================================
# Program entry point
# ==========================================================

if __name__ == "__main__":
    main()

