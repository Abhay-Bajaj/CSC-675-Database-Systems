import pytest

from app.orm.datatypes import Integer, String, Float, Date, Blob


def test_integer_sql():
    assert Integer("INT UNSIGNED").to_sql() == "INT UNSIGNED"


def test_invalid_integer_type():
    with pytest.raises(ValueError):
        Integer("WRONG")


def test_string_sql():
    assert String("VARCHAR", 60).to_sql() == "VARCHAR(60)"


def test_invalid_string_length():
    with pytest.raises(ValueError):
        String("VARCHAR", 0)


def test_decimal_sql():
    assert Float("DECIMAL UNSIGNED").to_sql() == "DECIMAL UNSIGNED"


def test_datetime_sql():
    assert Date("DATETIME").to_sql() == "DATETIME"


def test_invalid_date_type():
    with pytest.raises(ValueError):
        Date("WRONG")


def test_blob_sql():
    assert Blob().to_sql() == "BLOB"