# base.py
#
# Shared ORM base class for the Digital Media Library System.
# Models inherit from Base to receive schema generation and CRUD behavior.

from app.orm.connection import MySQL
from app.orm.columns import Column


class Base:
    """Base class inherited by all ORM model classes."""

    def __init__(self, **kwargs):
        """Initialize a model instance from keyword arguments."""
        self._persisted = kwargs.pop("_persisted", False)

        valid_columns = {name for name, _ in self.columns()}
        unknown = set(kwargs) - valid_columns
        if unknown:
            names = ", ".join(sorted(unknown))
            raise TypeError(
                f"Unexpected column(s) for {self.__class__.__name__}: {names}"
            )

        for key, value in kwargs.items():
            setattr(self, key, value)

    def get_value(self, name):
        """Return an instance value without falling back to a class-level Column."""
        return self.__dict__.get(name)

    @classmethod
    def table_descriptor(cls):
        """Return the exact database table name declared by the model."""
        return getattr(cls, "__table_name__", cls.__name__)

    @classmethod
    def columns(cls):
        """Return the model's declared Column objects in declaration order."""
        return [
            (name, value)
            for name, value in cls.__dict__.items()
            if isinstance(value, Column)
        ]

    @classmethod
    def column_names(cls):
        """Return the names of all declared model columns."""
        return tuple(name for name, _ in cls.columns())

    @classmethod
    def primary_keys(cls):
        """Return all primary-key column names in the declared order."""
        declared = getattr(cls, "__primary_keys__", None)

        if declared is not None:
            keys = tuple(declared)
        else:
            keys = tuple(
                name for name, column in cls.columns()
                if column.is_primary_key()
            )

        valid_columns = set(cls.column_names())
        invalid = [key for key in keys if key not in valid_columns]
        if invalid:
            raise ValueError(
                f"Invalid primary-key column(s) on {cls.__name__}: "
                + ", ".join(invalid)
            )

        return keys

    @classmethod
    def primary_key(cls):
        """Return the first primary key for backward compatibility."""
        keys = cls.primary_keys()
        return keys[0] if keys else None

    @classmethod
    def _validate_columns(cls, names):
        """Reject column names that are not declared by the model."""
        valid = set(cls.column_names())
        invalid = [name for name in names if name not in valid]
        if invalid:
            raise ValueError(
                f"Unknown column(s) for {cls.__name__}: "
                + ", ".join(invalid)
            )

    @staticmethod
    def _quote_identifier(identifier):
        """Quote a validated SQL identifier using MySQL backticks."""
        return "`" + identifier.replace("`", "``") + "`"

    @classmethod
    def _table_sql(cls):
        return cls._quote_identifier(cls.table_descriptor())

    @classmethod
    def _column_sql(cls, name):
        cls._validate_columns([name])
        return cls._quote_identifier(name)

    @classmethod
    def execute_query(cls, query, values=None, transaction="read", write_many=False):
        """Execute SQL with commit, rollback, and guaranteed cleanup."""
        if values is None:
            values = []

        connection, cursor = MySQL.instance()

        try:
            if write_many:
                cursor.executemany(query, values)
            else:
                cursor.execute(query, values)

            if transaction == "write":
                connection.commit()
                return cursor.lastrowid

            return cursor.fetchall()

        except Exception:
            if transaction == "write":
                connection.rollback()
            raise

        finally:
            cursor.close()
            connection.close()

    def save(self):
        """Insert a new row or update an existing row."""
        keys = self.primary_keys()
        if not keys:
            raise ValueError(
                f"{self.__class__.__name__} does not define a primary key"
            )

        key_values = [self.get_value(key) for key in keys]

        # Missing key values always indicate a new record.
        if any(value is None for value in key_values):
            self._insert()
            return self

        # Objects loaded through this ORM are known to exist.
        if self._persisted:
            self._update()
            return self

        # For manually assigned and composite keys, verify whether the row exists.
        existing = self.__class__.get(*key_values)
        if existing is None:
            self._insert()
        else:
            self._update()

        return self

    def _insert(self):
        """Insert the current instance into its database table."""
        keys = self.primary_keys()
        column_names = []
        placeholders = []
        values = []

        for name, column in self.columns():
            value = self.get_value(name)

            if name in keys and column.auto_increment and value is None:
                continue

            column_names.append(self._column_sql(name))
            placeholders.append("%s")
            values.append(value)

        if not column_names:
            raise ValueError("No values were supplied for insertion")

        query = (
            f"INSERT INTO {self._table_sql()} "
            f"({', '.join(column_names)}) "
            f"VALUES ({', '.join(placeholders)})"
        )

        new_id = self.execute_query(query, values, transaction="write")

        auto_increment_keys = [
            name
            for name, column in self.columns()
            if name in keys and column.auto_increment
        ]

        if len(auto_increment_keys) == 1:
            key = auto_increment_keys[0]
            if self.get_value(key) is None:
                setattr(self, key, new_id)

        self._persisted = True
        return self

    def _update(self):
        """Update the current row using every primary-key column."""
        keys = self.primary_keys()
        if not keys:
            raise ValueError(
                f"{self.__class__.__name__} does not define a primary key"
            )

        set_parts = []
        values = []

        for name, _ in self.columns():
            if name in keys:
                continue
            set_parts.append(f"{self._column_sql(name)} = %s")
            values.append(self.get_value(name))

        if not set_parts:
            raise ValueError("No non-primary-key columns are available to update")

        where_parts = []
        for key in keys:
            value = self.get_value(key)
            if value is None:
                raise ValueError(
                    f"Primary-key value '{key}' cannot be None during update"
                )
            where_parts.append(f"{self._column_sql(key)} = %s")
            values.append(value)

        query = (
            f"UPDATE {self._table_sql()} "
            f"SET {', '.join(set_parts)} "
            f"WHERE {' AND '.join(where_parts)}"
        )

        self.execute_query(query, values, transaction="write")
        self._persisted = True
        return self

    @classmethod
    def _normalize_key_values(cls, key_values, named_keys):
        """Normalize positional or named primary-key arguments."""
        keys = cls.primary_keys()
        if not keys:
            raise ValueError(f"{cls.__name__} does not define a primary key")

        if key_values and named_keys:
            raise ValueError(
                "Provide primary-key values either positionally or by name, not both"
            )

        if named_keys:
            if set(named_keys) != set(keys):
                raise ValueError(f"Expected primary keys: {keys}")
            return [named_keys[key] for key in keys]

        if len(key_values) == 1 and len(keys) > 1:
            first = key_values[0]
            if isinstance(first, dict):
                if set(first) != set(keys):
                    raise ValueError(f"Expected primary keys: {keys}")
                return [first[key] for key in keys]
            if isinstance(first, (tuple, list)):
                key_values = tuple(first)

        if len(key_values) != len(keys):
            raise ValueError(
                f"Expected {len(keys)} primary-key value(s): {keys}"
            )

        return list(key_values)

    @classmethod
    def get(cls, *key_values, **named_keys):
        """Retrieve one record by its complete primary key."""
        values = cls._normalize_key_values(key_values, named_keys)
        keys = cls.primary_keys()
        conditions = [f"{cls._column_sql(key)} = %s" for key in keys]

        query = (
            f"SELECT * FROM {cls._table_sql()} "
            f"WHERE {' AND '.join(conditions)}"
        )

        rows = cls.execute_query(query, values)
        if not rows:
            return None

        row = dict(rows[0])
        row["_persisted"] = True
        return cls(**row)

    @classmethod
    def delete(cls, *key_values, **named_keys):
        """Delete one record by its complete primary key."""
        values = cls._normalize_key_values(key_values, named_keys)
        keys = cls.primary_keys()
        conditions = [f"{cls._column_sql(key)} = %s" for key in keys]

        query = (
            f"DELETE FROM {cls._table_sql()} "
            f"WHERE {' AND '.join(conditions)}"
        )

        cls.execute_query(query, values, transaction="write")

    @classmethod
    def all(cls):
        """Return all rows as model instances."""
        rows = cls.execute_query(f"SELECT * FROM {cls._table_sql()}")
        results = []

        for row in rows:
            data = dict(row)
            data["_persisted"] = True
            results.append(cls(**data))

        return results

    @classmethod
    def query(cls, **filters):
        """Return rows matching equality filters."""
        cls._validate_columns(filters.keys())

        query = f"SELECT * FROM {cls._table_sql()}"
        values = []

        if filters:
            conditions = []
            for column, value in filters.items():
                conditions.append(f"{cls._column_sql(column)} = %s")
                values.append(value)
            query += " WHERE " + " AND ".join(conditions)

        rows = cls.execute_query(query, values)
        results = []

        for row in rows:
            data = dict(row)
            data["_persisted"] = True
            results.append(cls(**data))

        return results

    @classmethod
    def create(cls):
        """Create the model's table if it does not already exist."""
        cls.execute_query(cls.to_sql(), transaction="write")

    @classmethod
    def to_sql(cls):
        """Generate a CREATE TABLE statement for the model."""
        lines = []
        foreign_keys = []

        for name, column in cls.columns():
            lines.append(f"{cls._column_sql(name)} {column.to_sql()}")
            if column.is_foreign_key():
                foreign_keys.append(column.foreign_key_sql(name))

        keys = cls.primary_keys()
        if keys:
            quoted_keys = ", ".join(cls._column_sql(key) for key in keys)
            lines.append(f"PRIMARY KEY ({quoted_keys})")

        lines.extend(foreign_keys)

        return (
            f"CREATE TABLE IF NOT EXISTS {cls._table_sql()} "
            f"({', '.join(lines)})"
        )

    @classmethod
    def join(cls, models):
        """Join related models by declared foreign-key metadata."""
        query = f"SELECT * FROM {cls._table_sql()}"

        for model in models:
            other_table = model.table_descriptor()

            for name, column in cls.columns():
                if not column.is_foreign_key():
                    continue

                reference = column.foreign_key
                if not reference.startswith(other_table + "("):
                    continue

                other_column = reference.split("(", 1)[1].rstrip(")")
                model._validate_columns([other_column])

                query += (
                    f" JOIN {model._table_sql()} ON "
                    f"{cls._table_sql()}.{cls._column_sql(name)} = "
                    f"{model._table_sql()}.{model._column_sql(other_column)}"
                )

        return cls.execute_query(query)

    @classmethod
    def where(cls, **conditions):
        """Build a parameterized WHERE clause and its values."""
        cls._validate_columns(conditions.keys())
        parts = [f"{cls._column_sql(name)} = %s" for name in conditions]
        return " WHERE " + " AND ".join(parts), list(conditions.values())

    @classmethod
    def having(cls, **conditions):
        """Build a parameterized HAVING clause and its values."""
        cls._validate_columns(conditions.keys())
        parts = [f"{cls._column_sql(name)} = %s" for name in conditions]
        return " HAVING " + " AND ".join(parts), list(conditions.values())

    @classmethod
    def group_by(cls, *columns):
        """Build a GROUP BY clause for declared model columns."""
        cls._validate_columns(columns)
        quoted = [cls._column_sql(column) for column in columns]
        return " GROUP BY " + ", ".join(quoted)
