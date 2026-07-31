import unittest
from app.orm.columns import Column
class FakeType:
    """Simple datatype used to test Column independently."""
    def __init__(self, sql_text):
        self.sql_text = sql_text

    def to_sql(self):
        return self.sql_text
class TestColumn(unittest.TestCase):
    def test_basic_column(self):
        column = Column(FakeType("VARCHAR(50)"))
        self.assertEqual(column.to_sql(), "VARCHAR(50)")
        self.assertFalse(column.is_primary_key())
        self.assertFalse(column.is_foreign_key())
    def test_primary_key_column(self):
        column = Column(
            FakeType("INT UNSIGNED"),
            primary_key=True,
            nullable=False,
            auto_increment=True,
        )
        self.assertEqual(
            column.to_sql(),
            "INT UNSIGNED PRIMARY KEY NOT NULL AUTO_INCREMENT",
        )
        self.assertTrue(column.is_primary_key())
    def test_unique_not_null_column(self):
        column = Column(
            FakeType("VARCHAR(50)"),
            nullable=False,
            unique=True,
        )
        self.assertEqual(
            column.to_sql(),
            "VARCHAR(50) NOT NULL UNIQUE",
        )
    def test_foreign_key_column(self):
        column = Column(
            FakeType("INT UNSIGNED"),
            nullable=False,
            foreign_key="RegisteredUsers(registered_user_id)",
            on_delete="NO ACTION",
            on_update="NO ACTION",
        )
        self.assertEqual(
            column.to_sql(),
            (
                "INT UNSIGNED NOT NULL "
                "REFERENCES RegisteredUsers(registered_user_id) "
                "ON DELETE NO ACTION ON UPDATE NO ACTION"
            ),
        )
        self.assertTrue(column.is_foreign_key())
    def test_string_default(self):
        column = Column(
            FakeType("VARCHAR(20)"),
            default="active",
        )
        self.assertEqual(
            column.to_sql(),
            "VARCHAR(20) DEFAULT 'active'",
        )
    def test_sql_expression_default(self):
        column = Column(
            FakeType("DATETIME"),
            default="CURRENT_TIMESTAMP",
        )
        self.assertEqual(
            column.to_sql(),
            "DATETIME DEFAULT CURRENT_TIMESTAMP",
        )
    def test_boolean_default(self):
        column = Column(
            FakeType("BOOLEAN"),
            default=True,
        )
        self.assertEqual(
            column.to_sql(),
            "BOOLEAN DEFAULT TRUE",
        )
    def test_to_dict(self):
        column = Column(
            FakeType("VARCHAR(50)"),
            nullable=False,
            unique=True,
        )
        metadata = column.to_dict()
        self.assertEqual(metadata["type"], "VARCHAR(50)")
        self.assertFalse(metadata["nullable"])
        self.assertTrue(metadata["unique"])
if __name__ == "__main__":
    unittest.main()