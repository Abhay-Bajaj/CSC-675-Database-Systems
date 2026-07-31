# connection.py
#
# Owner: Abhay
#
# This file owns every low-level database concern for the ORM:
#   - opening MySQL connections and cursors,
#   - executing parameterised SQL (never string-formatted values -> no SQL injection),
#   - committing successful write transactions,
#   - rolling back failed transactions,
#   - and closing connections/cursors safely even when an error occurs.
#
# The rest of the ORM (base.py and the models) talk to the database ONLY through
# this class, so all connection handling lives in exactly one place.
#
# Two entry points are provided:
#   - MySQL.instance()  -> returns (connection, cursor). Kept for backwards
#                          compatibility because base.py opens/closes the
#                          connection itself around each operation.
#   - MySQL.execute()   -> a fully self-contained helper that opens a connection,
#                          runs parameterised SQL, commits or rolls back, and
#                          always closes its resources. Useful when a caller
#                          wants safe execution without managing the connection.

import mysql.connector
from mysql.connector import Error as MySQLError
from dotenv import load_dotenv
import os

# Load environment variables (DB_HOST, DB_USER, DB_PASSWORD, DB_NAME) from a .env file.
load_dotenv()


class ConnectionError(Exception):
    """Raised when the ORM cannot open a database connection."""
    pass


class MySQL:

    @staticmethod
    def _config():
        """Read database credentials from the environment (loaded from .env)."""
        return {
            "host": os.getenv("DB_HOST"),
            "user": os.getenv("DB_USER"),
            "password": os.getenv("DB_PASSWORD"),
            "database": os.getenv("DB_NAME"),
        }

    @staticmethod
    def instance():
        """Establish and return a (connection, cursor) pair to the MySQL database.

        Returns:
            tuple: (connection, cursor)
                - connection: a mysql.connector connection object
                - cursor: a dictionary cursor (rows come back as dicts, so callers
                  can access columns by name)

        Raises:
            ConnectionError: if the connection cannot be established. We wrap the
            driver error so callers get a single, predictable exception type and
            credentials are never leaked in the message.
        """
        try:
            connection = mysql.connector.connect(**MySQL._config())
        except MySQLError as error:
            # Do not echo the raw config; just report that the connection failed.
            raise ConnectionError("Could not connect to the database: " + str(error))

        # dictionary=True returns rows as dicts, enabling key-based column access.
        cursor = connection.cursor(dictionary=True)
        return connection, cursor

    @classmethod
    def execute(cls, query, params=None, commit=False, many=False):
        """Run a single parameterised statement with full transaction safety.

        This is the safe, self-contained execution path. It:
          - opens a fresh connection and cursor,
          - executes the query with parameters bound by the driver (%s placeholders),
          - commits when ``commit`` is True and returns the new row id,
          - fetches and returns all rows for read queries,
          - rolls back and re-raises on any error,
          - and always closes the cursor and connection.

        Args:
            query (str): SQL text using %s placeholders for every value.
            params (list|tuple|None): values to bind to the placeholders.
            commit (bool): True for writes (INSERT/UPDATE/DELETE/DDL), False for reads.
            many (bool): True to run executemany() over a sequence of param rows.

        Returns:
            - commit=True  -> cursor.lastrowid (id of the inserted row, if any)
            - commit=False -> list of dict rows from the SELECT
        """
        if params is None:
            params = []

        connection, cursor = cls.instance()
        try:
            if many:
                cursor.executemany(query, params)
            else:
                cursor.execute(query, params)

            if commit:
                connection.commit()
                return cursor.lastrowid
            return cursor.fetchall()
        except Exception as error:
            # A failed write must never leave a half-applied transaction behind.
            if commit:
                connection.rollback()
            print("Database error:", error)
            raise
        finally:
            # Always release resources, success or failure, to avoid leaks.
            cursor.close()
            connection.close()
