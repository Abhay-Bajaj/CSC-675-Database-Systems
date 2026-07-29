# this is just a set of words that count as SQL functions
# not normal text. if the default matches one of these we do not put quotes around it
SQL_EXPRESSIONS = {"CURRENT_TIMESTAMP", "CURRENT_DATE", "CURRENT_TIME", "NOW()"}
class Column:
    # this class stands for one column in a table
    # like if i have a users table, "username" would be one Column object
    """Holds the info for one column in a table."""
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
        # column_type should be a datatype object
        # like Integer() or String() that Kashif is making in datatypes.py
        self.type = column_type
        self.primary_key = primary_key
        self.nullable = nullable
        self.unique = unique
        self.foreign_key = foreign_key
        self.on_update = on_update
        self.on_delete = on_delete
        # default used to be True which was a bug, every column got DEFAULT TRUE
        # even when we did not set one. this is fixed now
        self.default = default
        self.auto_increment = auto_increment
    def validate_type(self):
        # this checks if self.type is a real datatype object
        # and not something wrong that got passed in by mistake
        """Check that self.type is a real datatype object.
        Raises:
            TypeError: if self.type has no working to_sql() method.
            ValueError: if to_sql() does not return good text.
        """
        # first check it has a to_sql method
        if not hasattr(self.type, "to_sql"):
            raise TypeError(
                "column_type must be a datatype object with a to_sql() method, "
                f"got {type(self.type).__name__}"
            )
        # make sure to_sql is a function and not just some other value
        if not callable(getattr(self.type, "to_sql")):
            raise TypeError("to_sql on the datatype object must be callable")
        # call it and check what it gives back
        sql_type = self.type.to_sql()
        if not isinstance(sql_type, str):
            raise ValueError(
                f"to_sql() must return text, got {type(sql_type).__name__}"
            )
        if sql_type.strip() == "":
            raise ValueError("to_sql() gave back empty text")
        return True
    def _format_default(self):
        # this function turns the default value into the right SQL text
        # depending on what type it is. bool has to be checked before int
        # or it breaks, learned that the hard way
        """Turn self.default into text for the DEFAULT keyword.
        Returns None if there is no default value.
        Raises:
            TypeError: if the default value is a type we do not support.
        """
        value = self.default
        if value is None:
            # no default was set so we skip the DEFAULT clause
            return None

        if isinstance(value, bool):
            # check this before int, since True and False also count as int in python
            return "TRUE" if value else "FALSE"
        if isinstance(value, (int, float)):
            # numbers do not need quotes
            return str(value)
        if isinstance(value, str):
            cleaned_value = value.strip()
            # something like CURRENT_TIMESTAMP should not get quotes
            if cleaned_value.upper() in SQL_EXPRESSIONS:
                return cleaned_value.upper()
            # normal text gets single quotes, and if it has an apostrophe
            # we double it so the SQL does not break
            escaped_value = value.replace("'", "''")
            return f"'{escaped_value}'"
        # if it is not one of the types above, like a list, dict, or date,
        # we raise an error instead of guessing how to write it
        raise TypeError(
            "Default values must be None, bool, int, float, or str."
        )
    def get_constraints(self):
        # this builds the constraint text like NOT NULL, UNIQUE, DEFAULT,
        # based on what was set for this column
        """Build the constraint text for this column."""
        constraints = []
        if self.primary_key:
            constraints.append("PRIMARY KEY")
        if not self.nullable:
            constraints.append("NOT NULL")
        if self.unique:
            constraints.append("UNIQUE")
        if self.auto_increment:
            constraints.append("AUTO_INCREMENT")
        formatted_default = self._format_default()
        if formatted_default is not None:
            constraints.append(f"DEFAULT {formatted_default}")
        # ON DELETE and ON UPDATE only make sense if there is a foreign key,
        # so these stay inside this if block on purpose
        if self.foreign_key:
            constraints.append(f"REFERENCES {self.foreign_key}")
            if self.on_delete:
                constraints.append(f"ON DELETE {self.on_delete}")
            if self.on_update:
                constraints.append(f"ON UPDATE {self.on_update}")
        return " ".join(constraints)
    def to_sql(self):
        # this puts everything together into the final SQL text for the column
        """Join the SQL type with all the constraints."""
        # we check the type here and not in init, since datatypes.py is not
        # fully done yet and we do not want imports to break right now
        self.validate_type()
        sql_type = self.type.to_sql()
        constraints = self.get_constraints()
        if constraints:
            return f"{sql_type} {constraints}"
        return sql_type
    def is_primary_key(self):
        # gives back true or false if this column is a primary key
        """Return True if this column is part of the primary key."""
        if self.primary_key:
            return True
        return False
    def is_foreign_key(self):
        # same idea but for foreign keys
        """Return True if this column has a foreign key."""
        if self.foreign_key:
            return True
        return False
    def to_dict(self):
        # this puts all the column info into a dictionary so we can
        # print it or use it somewhere else easily
        """Return all column info as a dictionary."""
        return {
            "type": self.type.to_sql(),
            "primary_key": self.primary_key,
            "nullable": self.nullable,
            "unique": self.unique,
            "foreign_key": self.foreign_key,
            "on_delete": self.on_delete,
            "on_update": self.on_update,
            "default": self.default,
            "auto_increment": self.auto_increment,
        }