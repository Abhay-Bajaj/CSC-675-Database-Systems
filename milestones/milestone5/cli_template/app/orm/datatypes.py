# datatypes.py
#
# This file defines the data types used in the ORM framework. Each class represents
# a specific column type that can be used in the database schema. These types
# are then used by the ORM's base class to define columns in database tables.
#
# The `Column` class in the ORM will reference these data types to configure the
# column's behavior, such as validating values, determining the SQL representation,
# and enforcing constraints.
#
# For example,
#   - The `Integer` class represents an INTEGER column type in SQL.
#   - The `String` class represents a TEXT column type with an optional length constraint.
#   - The `Boolean` class represents a BOOLEAN column type.
#
# Students should implement the missing methods for each type (e.g., `get_sql`, `validate`)
# to ensure proper integration with the ORM and the generation of valid SQL queries.
#
# Example usage in the ORM base class:
#
#   class User:
#       id = Column(Integer, primary_key=True)   # An INTEGER primary key column
#       name = Column(String(255), nullable=False)  # A TEXT column with a length of 255, not nullable
#       is_active = Column(Boolean, default=True)  # A BOOLEAN column with a default value of True
#       created_at = Column(Date)  # A DATE column
#
#   This would represent a "User" table with columns: "id", "name", "is_active", and "created_at".
#   The ORM will use the data types (Integer, String, Boolean, Date) to validate values and generate
#   SQL queries when interacting with the database.

class Integer:
    def __init__(self, type="INTEGER", length=None):
        self.type = type.upper()
        self.length = length
        self.validate()

    def validate(self):
        valid_types = [
            "INTEGER",
            "INT",
            "TINYINT",
            "SMALLINT",
            "MEDIUMINT",
            "BIGINT",
            "INT UNSIGNED",
            "INTEGER UNSIGNED",
            "TINYINT UNSIGNED",
            "SMALLINT UNSIGNED",
            "MEDIUMINT UNSIGNED",
            "BIGINT UNSIGNED"
        ]

        if self.type not in valid_types:
            raise ValueError(f"Invalid integer type: {self.type}")

        if self.length is not None:
            if not isinstance(self.length, int) or self.length <= 0:
                raise ValueError(
                    f"Length must be a positive integer, got {self.length}"
                )

        return True

    def to_sql(self):
        self.validate()

        if self.length is not None:
            return f"{self.type}({self.length})"

        return self.type


class String:
    def __init__(self, type="TEXT", length=None):
        self.type = type.upper()
        self.length = length
        self.validate()

    def validate(self):
        valid_types = [
            "TEXT",
            "VARCHAR",
            "CHAR",
            "LONGTEXT",
            "MEDIUMTEXT",
            "TINYTEXT"
        ]

        if self.type not in valid_types:
            raise ValueError(f"Invalid string type: {self.type}")

        if self.length is not None:
            if not isinstance(self.length, int) or self.length <= 0:
                raise ValueError(
                    f"Length must be a positive integer, got {self.length}"
                )

        return True

    def to_sql(self):
        self.validate()

        if self.length is not None:
            return f"{self.type}({self.length})"

        return self.type


class Float:
    def __init__(self, type="FLOAT"):
        self.type = type.upper()
        self.validate()

    def validate(self):
        valid_types = [
            "FLOAT",
            "DOUBLE",
            "REAL",
            "DECIMAL",
            "DECIMAL UNSIGNED"
        ]

        if self.type not in valid_types:
            raise ValueError(f"{self.type} is not a valid float type")

        return True

    def to_sql(self):
        self.validate()
        return self.type


class Boolean:
    def __init__(self):
        self.type = "BOOLEAN"

    def validate(self):
        if self.type != "BOOLEAN":
            raise ValueError(f"{self.type} is not a valid boolean type")

        return True

    def to_sql(self):
        self.validate()
        return self.type


class Date:
    def __init__(self, type="DATE"):
        self.type = type.upper()
        self.validate()

    def validate(self):
        valid_types = [
            "DATE",
            "DATETIME",
            "TIMESTAMP",
            "TIME"
        ]

        if self.type not in valid_types:
            raise ValueError(f"{self.type} is not a valid date/time type")

        return True

    def to_sql(self):
        self.validate()
        return self.type


class Blob:
    def __init__(self):
        self.type = "BLOB"

    def validate(self):
        return True

    def to_sql(self):
        return self.type