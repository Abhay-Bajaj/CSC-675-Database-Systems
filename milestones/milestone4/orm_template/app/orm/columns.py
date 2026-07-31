# columns.py
#
# This file defines the `Column` class used in the ORM framework. Each instance of
# the `Column` class represents a single column in a database table. The `Column` class
# allows us to define the column's data type, constraints (e.g., primary key, nullable, etc.),
# and foreign key relationships.
#
# The `Column` class is used by the ORM framework to map the attributes of Python classes
# (like `User`, `Post`, etc.) to actual database tables. The ORM will automatically generate
# the necessary SQL queries based on these column definitions.
#
# The `Column` class handles attributes such as:
#   - `column_type`: The type of the column (e.g., INTEGER, TEXT).
#   - `primary_key`: Whether the column is part of the primary key.
#   - `nullable`: Whether the column can be null.
#   - `unique`: Whether the column values must be unique.
#   - `foreign_key`: The foreign key constraint that relates to another table.
#
# Students need to implement the following methods to complete the functionality of this class:
#   - `get_sql()`: Generates the SQL representation of the column.
#   - `validate_type()`: Validates that the column's type is supported.
#   - `is_primary_key()`: Checks if the column is part of the primary key.
#   - `to_dict()`: Returns the column's configuration as a dictionary.
#   - `get_constraints()`: Generates a string of the column's constraints (e.g., "NOT NULL").
#   - `is_foreign_key()`: Checks if the column is a foreign key.
#
# Example usage in the ORM base class:
#
#   class User:
#       id = Column(Integer, primary_key=True)  # Primary key column of type Integer
#       name = Column(String(255), nullable=False)  # String column, not nullable
#       email = Column(String(100), unique=True)  # String column, with a unique constraint
#       created_at = Column(Date)  # Date column
#       profile_id = Column(Integer, foreign_key='Profile(id)')  # Foreign key referencing 'Profile' table
#
#   The ORM will use these `Column` instances to define the table schema and generate the
#   corresponding SQL for table creation, validation, and foreign key enforcement.

from app.orm.datatypes import Integer, String, Float, Boolean, Date, Blob


class Column:
    def __init__(
        self,
        column_type,
        primary_key=False,
        nullable=True,
        unique=False,
        foreign_key=None,
        default=None,
        on_delete=None,
        on_update=None,
        auto_increment=False
    ):
        self.type = column_type
        self.primary_key = primary_key
        self.nullable = nullable
        self.unique = unique
        self.foreign_key = foreign_key
        self.on_update = on_update
        self.on_delete = on_delete
        self.default = default
        self.auto_increment = auto_increment

    # Return the SQL representation of the column
    def to_sql(self):
        self.validate_type()
        sql = self.type.to_sql()
        constraints = self.get_constraints()

        if constraints != "":
            sql += " " + constraints

        return sql

    # Validate datatype
    def validate_type(self):
        allowed = (Integer, String, Float, Boolean, Date, Blob)

        if not isinstance(self.type, allowed):
            raise TypeError("Column type must come from datatypes.py")

        return True

    # Check if column is primary key
    def is_primary_key(self):
        return self.primary_key

    # Dictionary representation
    def to_dict(self):
        return {
            "type": self.type.to_sql(),
            "primary_key": self.primary_key,
            "nullable": self.nullable,
            "unique": self.unique,
            "foreign_key": self.foreign_key,
            "default": self.default,
            "auto_increment": self.auto_increment,
        }

    # Build column constraints
    def get_constraints(self):
        parts = []

        if not self.nullable:
            parts.append("NOT NULL")

        if self.auto_increment:
            parts.append("AUTO_INCREMENT")

        if self.unique:
            parts.append("UNIQUE")

        if self.default is not None:
            if isinstance(self.default, str):
                parts.append(f"DEFAULT '{self.default}'")
            else:
                parts.append(f"DEFAULT {self.default}")

        return " ".join(parts)

    # Generate FOREIGN KEY SQL
    def foreign_key_sql(self, column_name):
        if self.foreign_key is None:
            return ""

        sql = (
            f"FOREIGN KEY ({column_name}) "
            f"REFERENCES {self.foreign_key}"
        )

        if self.on_delete is not None:
            sql += f" ON DELETE {self.on_delete}"

        if self.on_update is not None:
            sql += f" ON UPDATE {self.on_update}"

        return sql

    # Check if column has a foreign key
    def is_foreign_key(self):
        return self.foreign_key is not None