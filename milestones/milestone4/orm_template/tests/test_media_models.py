from app.models.media_type import MediaType
from app.models.media_volume_system_class import MediaVolumeSystemClasses
from app.models.media_volume_system_decimal import MediaVolumeSystemDecimals
from app.models.media_volume import MediaVolumes


def test_media_type_primary_key():
    assert MediaType.primary_key() == "media_type_id"


def test_media_class_primary_key():
    assert MediaVolumeSystemClasses.primary_key() == "class_id"


def test_media_decimal_primary_key():
    assert MediaVolumeSystemDecimals.primary_key() == "decimal_id"


def test_media_volume_primary_key():
    assert MediaVolumes.primary_key() == "media_volume_id"


def test_media_type_sql():
    sql = MediaType.to_sql()

    assert "CREATE TABLE" in sql
    assert "MediaType" in sql
    assert "PRIMARY KEY" in sql


def test_media_class_sql():
    sql = MediaVolumeSystemClasses.to_sql()

    assert "CREATE TABLE" in sql
    assert "MediaVolumeSystemClasses" in sql
    assert "PRIMARY KEY" in sql


def test_media_decimal_sql():
    sql = MediaVolumeSystemDecimals.to_sql()

    assert "FOREIGN KEY" in sql
    assert "MediaVolumeSystemClasses" in sql


def test_media_volume_sql():
    sql = MediaVolumes.to_sql()

    assert "FOREIGN KEY" in sql
    assert "MediaType" in sql
    assert "UserAccounts" in sql