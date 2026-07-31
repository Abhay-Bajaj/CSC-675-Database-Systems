from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String


class MediaVolumeSystemClasses(Base):
    class_id = Column(
        Integer("INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        default=None
    )

    parent_class_id = Column(
        Integer("INT"),
        nullable=True,
        default=None
    )

    class_number = Column(
        Integer("INT"),
        nullable=False,
        unique=True,
        default=None
    )

    class_name = Column(
        String("VARCHAR", 45),
        nullable=False,
        default=None
    )

    record_timestamp = Column(
        String("VARCHAR", 45),
        nullable=False,
        default=None
    )