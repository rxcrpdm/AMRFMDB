
import mysql.connector
from mysql.connector import Error
from datetime import datetime, timezone
from datetime import datetime, timezone, timedelta



# ============================================================
# Database configuration
# ============================================================

MYSQL_HOST = "localhost"
MYSQL_PORT = 3306

DATABASE_NAME = "AMRFM_DB"

APP_USER = "racrv"
APP_PASSWORD = "mizzou"


# ============================================================
# Function: assign_a_mission_to_a_robot()
# ============================================================

def assign_a_mission_to_a_robot(
        connection,
        robot_id,
        mission_type,
        priority,
        current_time,
        start_time,
        end_time,
        waypoint_id_array):

    cursor = connection.cursor()

    try:

        # ----------------------------------------------------
        # Begin database transaction
        # ----------------------------------------------------

        connection.start_transaction()

        # ----------------------------------------------------
        # 1. Generate a new Mission_ID
        # ----------------------------------------------------

        sql = """
            SELECT COALESCE(MAX(Mission_ID), 0) + 1
            FROM MISSION
            FOR UPDATE
        """

        cursor.execute(sql)

        mission_id = cursor.fetchone()[0]

        print("New Mission_ID:", mission_id)

        # ----------------------------------------------------
        # 2. Check existence of the robot
        # ----------------------------------------------------

        sql = """
            SELECT Robot_ID
            FROM ROBOT
            WHERE Robot_ID = %s
        """

        cursor.execute(sql, (robot_id,))

        result = cursor.fetchone()

        if result is None:
            raise ValueError(
                "robot_id does not exist in ROBOT table"
            )

        print("robot_id exists in ROBOT table")

        # ----------------------------------------------------
        # 3. Check robot registration
        # ----------------------------------------------------

        sql = """
            SELECT Robot_ID
            FROM ROBOT_REGISTRATION
            WHERE Robot_ID = %s
        """

        cursor.execute(sql, (robot_id,))

        result = cursor.fetchone()

        if result is None:
            raise ValueError(
                "robot_id does not exist in ROBOT_REGISTRATION table"
            )

        print("robot_id exists in ROBOT_REGISTRATION table")

        # ----------------------------------------------------
        # 4. Check robot status
        # ----------------------------------------------------

        sql = """
            SELECT Status
            FROM ROBOT_STATUS
            WHERE Robot_ID = %s
        """

        cursor.execute(sql, (robot_id,))

        result = cursor.fetchall()

        statuses = [row[0] for row in result]

        if "Navigating" not in statuses:
            raise ValueError(
                "status for given robot_id is not Navigating"
            )

        print("status for given robot_id is Navigating")

        # ----------------------------------------------------
        # 5. Check mission timing validity
        # ----------------------------------------------------

        

        if start_time.tzinfo is None or end_time.tzinfo is None:
            raise ValueError(
                "start_time and end_time must be timezone-aware"
            )

        if start_time < current_time or end_time <= start_time:
            raise ValueError(
                "timing is invalid for the mission."
            )

        print("timing is valid for the mission.")

        # ----------------------------------------------------
        # 6. Validate waypoint IDs
        # ----------------------------------------------------

        if not waypoint_id_array:
            raise ValueError(
                "waypoint_id_array must contain at least one waypoint"
            )

        # Check that waypoint IDs are unique.
        if len(waypoint_id_array) != len(set(waypoint_id_array)):
            raise ValueError(
                "Duplicate waypoint IDs are not allowed"
            )

        for waypoint_id in waypoint_id_array:

            sql = """
                SELECT Waypoint_ID
                FROM WAYPOINT
                WHERE Waypoint_ID = %s
            """

            cursor.execute(sql, (waypoint_id,))

            result = cursor.fetchone()

            if result is None:
                raise ValueError(
                    f"waypoint_id {waypoint_id} "
                    "does not exist in WAYPOINT table."
                )

        print("All waypoint IDs exist in WAYPOINT table.")

        # ----------------------------------------------------
        # 7. Insert the new mission
        # ----------------------------------------------------

        sql = """
            INSERT INTO MISSION
            (
                Mission_ID,
                Robot_ID,
                Mission_Type,
                Priority,
                Start_Time,
                End_Time
            )
            VALUES (%s, %s, %s, %s, %s, %s)
        """

        cursor.execute(
            sql,
            (
                mission_id,
                robot_id,
                mission_type,
                priority,
                start_time.astimezone(timezone.utc).replace(tzinfo=None),
                end_time.astimezone(timezone.utc).replace(tzinfo=None)
            )
        )

        # ----------------------------------------------------
        # 8. Insert mission waypoints in the specified order
        # ----------------------------------------------------

        sql = """
            INSERT INTO MISSION_WAYPOINT
            (
                Mission_ID,
                Waypoint_ID
            )
            VALUES (%s, %s)
        """

        for waypoint_id in waypoint_id_array:

            cursor.execute(
                sql,
                (mission_id, waypoint_id)
            )

        # ----------------------------------------------------
        # 9. Insert mission status
        # ----------------------------------------------------

        status = "In_Progress"

        sql = """
            INSERT INTO MISSION_STATUS
            (
                Mission_ID,
                Status
            )
            VALUES (%s, %s)
        """

        cursor.execute(
            sql,
            (mission_id, status)
        )

        # ----------------------------------------------------
        # 10. Commit transaction
        # ----------------------------------------------------

        connection.commit()

        print(
            "mission is successfully assigned to the robot."
        )

        return mission_id

    except Exception:

        # Roll back all database modifications if an error occurs.
        connection.rollback()

        raise

    finally:

        cursor.close()


# ============================================================
# Function: main()
# ============================================================

def main():

    connection = None

    try:

        # ----------------------------------------------------
        # Connect to MySQL database
        # ----------------------------------------------------

        connection = mysql.connector.connect(
            host=MYSQL_HOST,
            port=MYSQL_PORT,
            database=DATABASE_NAME,
            user=APP_USER,
            password=APP_PASSWORD
        )

        if connection.is_connected():

            print("Successfully connected to AMRFM_DB.")

            # ------------------------------------------------
            # Mission parameters
            # ------------------------------------------------

            robot_id = 2002

            mission_type = "Inventory_Scanning"

            priority = 1
            
            current_time = datetime.now(timezone.utc)
            
            start_time = current_time + timedelta(hours=2)
            end_time = current_time + timedelta(hours=4)

            # start_time = datetime.fromisoformat("2026-11-27 08:00:00+00:00")

            # end_time = datetime.fromisoformat("2026-11-27 10:00:00+00:00")

            waypoint_id_array = [
                2004,
                2005,
                2008,
                2007,
                2001,
                2006
            ]

            # ------------------------------------------------
            # Assign mission to robot
            # ------------------------------------------------

            mission_id = assign_a_mission_to_a_robot(
                connection,
                robot_id,
                mission_type,
                priority,
                current_time,
                start_time,
                end_time,
                waypoint_id_array
            )

            # ------------------------------------------------
            # Display returned Mission_ID
            # ------------------------------------------------

            print("\nMission assignment completed.")

            print("Generated Mission_ID:", mission_id)

    except ValueError as e:

        print("\nERROR:", e)

    except Error as e:

        print("\nMYSQL DATABASE ERROR:", e)

    except Exception as e:

        print("\nUNEXPECTED ERROR:", e)

    finally:

        if connection is not None and connection.is_connected():

            connection.close()

            print("\nMySQL database connection closed.")


# ============================================================
# Program entry point
# ============================================================

if __name__ == "__main__":

    main()

