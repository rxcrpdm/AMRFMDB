import mysql.connector
from mysql.connector import Error
from datetime import date
from dateutil.relativedelta import relativedelta


# ==========================================================
# Database configuration
# ==========================================================

MYSQL_HOST = "localhost"
MYSQL_PORT = 3306

DATABASE_NAME = "AMRFM_DB"

APP_USER = "racrv"
APP_PASSWORD = "mizzou"


# ==========================================================
# Function: compute_cost()
# ==========================================================

def compute_cost(maintenance_type):

    mntnc_cost = 0

    if maintenance_type == "Preventive Maintenance":
        mntnc_cost = 1000

    elif maintenance_type == "Corrective Maintenance":
        mntnc_cost = 500

    elif maintenance_type == "Predictive Maintenance":
        mntnc_cost = 700

    elif maintenance_type == "Breakdown Maintenance":
        mntnc_cost = 2000

    elif maintenance_type == "Condition-Based Maintenance":
        mntnc_cost = 1500

    return mntnc_cost


# ==========================================================
# Function: manage_robot_maintenance_history()
# ==========================================================

def manage_robot_maintenance_history(
        connection,
        user_input,
        robot_id,
        maintenance_type,
        description,
        technician):

    cursor = connection.cursor()

    try:

        # --------------------------------------------------
        # Step 1: Check existence of the robot.
        # --------------------------------------------------

        sql_query = """
            SELECT Robot_ID
            FROM ROBOT
            WHERE Robot_ID = %s
        """

        cursor.execute(sql_query, (robot_id,))

        result = cursor.fetchone()

        if result is None:

            print("Error: robot_id does not exist in ROBOT table")

            return

        else:

            print("robot_id exists in ROBOT table")


        # --------------------------------------------------
        # Step 2: Check robot registration.
        # --------------------------------------------------

        sql_query = """
            SELECT Robot_ID
            FROM ROBOT_REGISTRATION
            WHERE Robot_ID = %s
        """

        cursor.execute(sql_query, (robot_id,))

        result = cursor.fetchone()

        if result is None:

            print(
                "Error: robot_id does not exist "
                "in ROBOT_REGISTRATION table"
            )

            return

        else:

            print(
                "robot_id exists in ROBOT_REGISTRATION table"
            )


        # --------------------------------------------------
        # Step 3: Process new maintenance.
        # --------------------------------------------------

        if user_input == "new_maintenance":

            # Get today's date.

            current_service_date = date.today()


            # Get the highest sequence number for this robot.

            sql_query = """
                SELECT MAX(Sequence_Number)
                FROM MAINTENANCE_HISTORY
                WHERE Robot_ID = %s
            """

            cursor.execute(sql_query, (robot_id,))

            result = cursor.fetchone()

            latest_sequence_number = result[0]

            if latest_sequence_number is None:

                latest_sequence_number = 0


            # Generate the next sequence number.

            sequence_number = latest_sequence_number + 1


            # Compute maintenance cost.

            cost = compute_cost(maintenance_type)

            if cost == 0:

                print("Error: Invalid maintenance_type")

                return


            # Calculate next service date (6 months later).

            next_service_date = (
                current_service_date + relativedelta(months=6)
            )


            # Create the maintenance record.

            maintenance_record = (
                robot_id,
                sequence_number,
                current_service_date,
                maintenance_type,
                description,
                technician,
                cost,
                next_service_date
            )


            # Insert the maintenance record.

            sql_query = """
                INSERT INTO MAINTENANCE_HISTORY
                (
                    Robot_ID,
                    Sequence_Number,
                    Maintenance_Date,
                    Maintenance_Type,
                    Description,
                    Technician,
                    Cost,
                    Next_Service_Date
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
            """

            cursor.execute(sql_query, maintenance_record)

            # Commit is not explicitly called here.
            # No explicit transaction or locking statement
            # is created by this application.


            # Display the newly inserted maintenance record.

            print("\nNew maintenance record successfully inserted:")

            print("---------------------------------------------")

            print("Robot ID:          ", robot_id)
            print("Sequence Number:   ", sequence_number)
            print("Maintenance Date:  ", current_service_date)
            print("Maintenance Type:  ", maintenance_type)
            print("Description:       ", description)
            print("Technician:        ", technician)
            print("Cost:              ", cost)
            print("Next Service Date: ", next_service_date)

            print("---------------------------------------------")


        # --------------------------------------------------
        # Step 4: Retrieve past maintenance history.
        # --------------------------------------------------

        elif user_input == "past_maintenance":

            sql_query = """
                SELECT
                    Robot_ID,
                    Sequence_Number,
                    Maintenance_Date,
                    Maintenance_Type,
                    Description,
                    Technician,
                    Cost,
                    Next_Service_Date
                FROM MAINTENANCE_HISTORY
                WHERE Robot_ID = %s
                ORDER BY Sequence_Number
            """

            cursor.execute(sql_query, (robot_id,))

            maintenance_record_array = cursor.fetchall()


            if not maintenance_record_array:

                print(
                    "No maintenance history found for robot_id:",
                    robot_id
                )

            else:

                print("\nMaintenance history for Robot ID:", robot_id)

                print("=============================================")

                for maintenance_record in maintenance_record_array:

                    print("\nRobot ID:          ", maintenance_record[0])
                    print("Sequence Number:   ", maintenance_record[1])
                    print("Maintenance Date:  ", maintenance_record[2])
                    print("Maintenance Type:  ", maintenance_record[3])
                    print("Description:       ", maintenance_record[4])
                    print("Technician:        ", maintenance_record[5])
                    print("Cost:              ", maintenance_record[6])
                    print("Next Service Date: ", maintenance_record[7])

                    print("---------------------------------------------")


        else:

            print(
                "Error: Invalid user_input. "
                "Use 'new_maintenance' or 'past_maintenance'."
            )

    except Error as e:

        print("MySQL Error:", e)

    finally:

        cursor.close()


# ==========================================================
# Function: main()
# ==========================================================

def main():

    connection = None

    try:

        # Establish database connection.

        connection = mysql.connector.connect(
            host=MYSQL_HOST,
            port=MYSQL_PORT,
            user=APP_USER,
            password=APP_PASSWORD,
            database=DATABASE_NAME,
            autocommit=True
        )


        if connection.is_connected():

            print("Successfully connected to AMRFM_DB.")


        # --------------------------------------------------
        # Input parameters.
        # --------------------------------------------------

        user_input = "past_maintenance"

        robot_id = 2002

        maintenance_type = "Preventive Maintenance"

        description = "Robot 2002 sensors are calibrated"

        technician = "Riddhiman Acharya"


        # --------------------------------------------------
        # Call manage_robot_maintenance_history().
        # --------------------------------------------------

        manage_robot_maintenance_history(
            connection,
            user_input,
            robot_id,
            maintenance_type,
            description,
            technician
        )


    except Error as e:

        print("Database connection error:", e)


    finally:

        # Close database connection.

        if connection is not None and connection.is_connected():

            connection.close()

            print("\nDatabase connection closed.")


# ==========================================================
# Main program execution.
# ==========================================================

if __name__ == "__main__":

    main()

