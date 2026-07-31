from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String, Float, Date
from app.orm.relations import Relation

from app.models.media_volume_system_class import MediaVolumeSystemClasses


class MediaVolumeSystemDecimals(Base):
    decimal_id = Column(
        Integer("INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
        default=None
    )

    decimal_value = Column(
        Float("DECIMAL UNSIGNED"),
        nullable=False,
        unique=True,
        default=None
    )

    topic = Column(
        String("VARCHAR", 60),
        nullable=False,
        default=None
    )

    subject_description = Column(
        String("TEXT"),
        nullable=True,
        default=None
    )

    record_timestamp = Column(
        Date("DATETIME"),
        nullable=False,
        default=None
    )

    FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID = Column(
        Integer("INT UNSIGNED"),
        nullable=False,
        foreign_key="MediaVolumeSystemClasses(class_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
        default=None
    )


MediaVolumeSystemClasses.decimals = Relation(
    MediaVolumeSystemClasses,
    MediaVolumeSystemDecimals,
    "FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID",
    backref="media_class"
)