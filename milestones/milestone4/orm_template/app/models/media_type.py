from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String


class MediaType(Base):
    media_type_id = Column(
        Integer("INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
        default=None
    )

    media_type_name = Column(
        String("VARCHAR", 50),
        nullable=False,
        unique=True,
        default=None
    )

    media_type_description = Column(
        String("TEXT"),
        nullable=True,
        default=None
    )