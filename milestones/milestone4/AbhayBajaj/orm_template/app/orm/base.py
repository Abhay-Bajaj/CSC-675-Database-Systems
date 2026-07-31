# base.py
#
# This file defines the `Base` class, which serves as the foundation for all ORM models.
# The `Base` class provides essential methods for interacting with the database, such as:
#   - `save()`: Insert or update the current model instance in the database.
#   - `_insert()`: Insert the current instance into the database (private method).
#   - `_update()`: Update the current instance in the database (private method).
#   - `get()`: Retrieve a record by its ID.
#   - `delete()`: Delete a record by its ID.
#   - `all()`: Retrieve all records of the model from the database.
#   - `query()`: Query records based on filter conditions.
#   - `create_schema()`: Generate the schema (sql code) for the model in the database.
#   - `create()`: Uses the generated schema from the previous function to create a table in the database based on the model's schema.
#   - `join()`: Join multiple models together for data retrieval.
#   - `where()`: Add WHERE conditions to queries.
#   - `having()`: Add HAVING conditions to queries.
#   - `group_by()`: Add GROUP BY clauses to queries.
#
# Connection management is critical. Every method interacting with the database must:
#   - Open a new connection and cursor at the start of the operation.
#   - Close the cursor and connection after the operation is complete,
#     whether the operation is successful or not, to avoid memory leaks.
#   - Transactions must be committed on success, and rolled back on failure.
#
# Students should implement proper connection management in each method, including:
#   - Using `try`, `except`, and `finally` to ensure the connection and cursor are always closed.
#   - Handling potential exceptions during database operations and performing rollbacks if needed.
#
# The `Base` class is meant to be subclassed, and any model that extends `Base` will automatically
# inherit the methods for database interaction.

from app.orm.connection import MySQL
from app.orm.columns import Column
from weakref import WeakValueDictionary



class Base:

    def get_value(self, name):
        return self.__dict__.get(name)

    def __init__(self, **kwargs):
        """Initialize model instance with attributes."""
        for key, value in kwargs.items():
            setattr(self, key, value)


    def save(self):
        """Insert or update the record in the database.

        TODO:
            - If the model instance has an `id`, call `_update()` to update the existing record.
            - Otherwise, call `_insert()` to insert the new record.
            - Ensure connection and cursor management is handled properly (open and close as needed).
        """
        pk = self.primary_key()
        pk_value = self.get_value(pk)
        if pk_value is not None:
            self._update()
        else:
            self._insert()

    def _insert(self):
        """Insert the current instance into the database.

        TODO:
            - Open a new connection and cursor.
            - Construct the `INSERT` SQL query to add the model instance.
            - Ensure the connection and cursor are properly closed after the operation, even if an error occurs.
            - Commit the transaction if successful; rollback if there's an error.
        """
        table = self.table_descriptor()
        pk = self.primary_key()
 
        column_names = []
        placeholders = []
        values = []
        for name, col in self.columns():
            value = self.get_value(name)
            if name == pk and col.auto_increment and value is None:
                continue
            column_names.append(name)
            placeholders.append("%s")
            values.append(value)
 
        query = ("INSERT INTO " + table +
                 " (" + ", ".join(column_names) + ")" +
                 " VALUES (" + ", ".join(placeholders) + ")")
 
        new_id = self.execute_query(query, values, transaction='write')
        if self.get_value(pk) is None:
            setattr(self, pk, new_id)

    def _update(self):
        """Update the current instance in the database.

        TODO:
            - Open a new connection and cursor.
            - Construct the `UPDATE` SQL query to modify the existing record.
            - Ensure the connection and cursor are properly closed after the operation, even if an error occurs.
            - Commit the transaction if successful; rollback if there's an error.
        """
        table = self.table_descriptor()
        pk = self.primary_key()
 
        set_parts = []
        values = []
        for name, col in self.columns():
            if name == pk:
                continue 
            set_parts.append(name + " = %s")
            values.append(self.get_value(name))
 
        values.append(self.get_value(pk))
        query = ("UPDATE " + table +
                 " SET " + ", ".join(set_parts) +
                 " WHERE " + pk + " = %s")
 
        self.execute_query(query, values, transaction='write')

    @classmethod
    def execute_query(cls, query, values=None, transaction='read', write_many=False):
        if values is None:
            values = []
        connection, cursor = MySQL.instance()
        try:
            if write_many:
                cursor.executemany(query, values)
            else:
                cursor.execute(query, values)
            if transaction == 'write':
                connection.commit()
                return cursor.lastrowid
            else:
                return cursor.fetchall()
        except Exception as error:
            if transaction == 'write':
                connection.rollback()
            print("Database error:", error)
            raise
        finally:
            cursor.close()
            connection.close()

    @classmethod
    def get(cls, id):
        query = ("SELECT * FROM " + cls.table_descriptor() + " WHERE " + cls.primary_key() + " = %s")
        rows = cls.execute_query(query, [id])
        if len(rows) == 0:
            return None
        return cls(**rows[0])

    @classmethod
    def delete(cls, id):
        """Delete a record from the database by its ID.

        TODO:
            - Open a connection and cursor.
            - Construct the `DELETE` SQL query to remove the record by its primary key (`id`).
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        query = ("DELETE FROM " + cls.table_descriptor() + " WHERE " + cls.primary_key() + " = %s")
        cls.execute_query(query, [id], transaction='write')

    @classmethod
    def all(cls):
        """Retrieve all records of this model from the database.

        TODO:
            - Open a connection and cursor.
            - Construct the `SELECT` SQL query to fetch all records.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the results as instances of the model.
        """
        query = "SELECT * FROM " + cls.table_descriptor()
        rows = cls.execute_query(query)
        results = []
        for row in rows:
            results.append(cls(**row))
        return results

    @classmethod
    def query(cls, **filters):
        """Query records based on filters.

        TODO:
            - Open a connection and cursor.
            - Construct the `SELECT` SQL query using the provided filters as conditions.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the results as instances of the model.
        """
        query = "SELECT * FROM " + cls.table_descriptor()
        values = []
        if len(filters) > 0:
            conditions = []
            for column, value in filters.items():
                conditions.append(column + " = %s")
                values.append(value)
            query = query + " WHERE " + " AND ".join(conditions)
 
        rows = cls.execute_query(query, values)
        results = []
        for row in rows:
            results.append(cls(**row))
        return results

    @classmethod
    def create(cls):
        """Create a table for an existing schema.

        TODO:
            - Open a connection and cursor.
            - Construct the `CREATE TABLE` SQL query using the provided schema.
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        cls.execute_query(cls.to_sql(), transaction='write')

    @classmethod
    def to_sql(cls):
        """Generate the schema for the model in the database.

        TODO:
            - Open a connection and cursor.
            - Construct the `CREATE SCHEMA` SQL query using the provided descriptor.
            - Ensure the connection and cursor are properly closed after the operation.
            - Commit the transaction if successful; rollback if there's an error.
        """
        table = cls.table_descriptor()
 
        lines = []
        pk_names = []
        fk_lines = []
        for name, col in cls.columns():
            lines.append(name + " " + col.to_sql())
            if col.is_primary_key():
                pk_names.append(name)
            if col.is_foreign_key():
                fk_lines.append(col.foreign_key_sql(name))
 
        if len(pk_names) > 0:
            lines.append("PRIMARY KEY (" + ", ".join(pk_names) + ")")
        for fk in fk_lines:
            lines.append(fk)
 
        return ("CREATE TABLE IF NOT EXISTS " + table + " (" + ", ".join(lines) + ")")

    @classmethod
    def join(cls, models):
        """Join multiple models to organize your data.

        TODO:
            - Open a connection and cursor.
            - Construct the appropriate `JOIN` SQL query to combine data from multiple models.
            - Ensure the connection and cursor are properly closed after the operation.
            - Return the joined results.
        """
        query = "SELECT * FROM " + cls.table_descriptor()
        for model in models:
            other_table = model.table_descriptor()
            for name, col in cls.columns():
                if col.is_foreign_key() and col.foreign_key.startswith(other_table + "("):
                    other_column = col.foreign_key.split("(")[1].rstrip(")")
                    query = (query + " JOIN " + other_table + " ON " + cls.table_descriptor() + "." + name + " = " + other_table + "." + other_column)
        return cls.execute_query(query)

    @classmethod
    def where(cls, **conditions):
        """Add WHERE conditions to a query.

        TODO:
            - This method should help in adding WHERE conditions to any SELECT query.
            - Build the WHERE clause dynamically based on the given conditions (e.g., `WHERE column = value`).
            - Return the generated WHERE condition string.
        """
        parts = []
        for column, value in conditions.items():
            if isinstance(value, str):
                parts.append(column + " = '" + value + "'")
            else:
                parts.append(column + " = " + str(value))
        return " WHERE " + " AND ".join(parts)

    @classmethod
    def having(cls, **conditions):
        """Add HAVING conditions to a query.

        TODO:
            - This method should help in adding HAVING conditions to a query.
            - Construct the HAVING clause dynamically (useful when performing aggregate functions).
            - Return the generated HAVING condition string.
        """
        parts = []
        for column, value in conditions.items():
            if isinstance(value, str):
                parts.append(column + " = '" + value + "'")
            else:
                parts.append(column + " = " + str(value))
        return " HAVING " + " AND ".join(parts)

    @classmethod
    def group_by(cls, *columns):
        """Add GROUP BY clauses to a query.

        TODO:
            - This method should help in adding GROUP BY clauses to any SELECT query.
            - Construct the GROUP BY clause dynamically based on the provided columns (e.g., `GROUP BY column1, column2`).
            - Return the generated GROUP BY condition string.
        """
        return " GROUP BY " + ", ".join(columns)

    @classmethod
    def table_descriptor(cls):
        return cls.__name__

    # Remove this
    @classmethod
    def columns(cls):
        cols = []
        for name, value in cls.__dict__.items():
            if isinstance(value, Column):
                cols.append((name, value))
        return cols

    # Remove this
    @classmethod
    def primary_key(cls):
        for name, col in cls.columns():
            if col.is_primary_key():
                return name
        return None

















