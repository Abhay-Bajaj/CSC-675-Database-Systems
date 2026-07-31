from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String, Date
from app.orm.relations import Relation

from app.models.model import UserAccounts
from app.models.media_type import MediaType
from app.models.media_volume_system_decimal import MediaVolumeSystemDecimals


class MediaVolumes(Base):
    media_volume_id = Column(
        Integer("INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
        default=None
    )

    media_title = Column(
        String("VARCHAR", 60),
        nullable=False,
        default=None
    )

    media_description = Column(
        String("TEXT"),
        nullable=True,
        default=None
    )

    file_location = Column(
        String("VARCHAR", 255),
        nullable=False,
        default=None
    )

    upload_date = Column(
        Date("DATE"),
        nullable=False,
        default=None
    )

    record_timestamp = Column(
        Date("DATETIME"),
        nullable=False,
        default=None
    )

    FK_MEDIAVOLUMES_USER_ACCOUNT_ID = Column(
        Integer("INT UNSIGNED"),
        nullable=False,
        foreign_key="UserAccounts(user_account_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
        default=None
    )

    FK_MEDIAVOLUMES_MEDIA_TYPE_ID = Column(
        Integer("INT UNSIGNED"),
        nullable=False,
        foreign_key="MediaType(media_type_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
        default=None
    )

    FK_MEDIAVOLUMESYSTEMDECIMALS_DECIMAL_ID = Column(
        Integer("INT UNSIGNED"),
        nullable=False,
        foreign_key="MediaVolumeSystemDecimals(decimal_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
        default=None
    )

    FK_MEDIAVOLUMES_CHANNEL_ID = Column(
        Integer("INT UNSIGNED"),
        nullable=False,
        foreign_key="ContentProviderChannels(channel_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
        default=None
    )


UserAccounts.media_volumes = Relation(
    UserAccounts,
    MediaVolumes,
    "FK_MEDIAVOLUMES_USER_ACCOUNT_ID",
    backref="user_account"
)

MediaType.media_volumes = Relation(
    MediaType,
    MediaVolumes,
    "FK_MEDIAVOLUMES_MEDIA_TYPE_ID",
    backref="media_type"
)

MediaVolumeSystemDecimals.media_volumes = Relation(
    MediaVolumeSystemDecimals,
    MediaVolumes,
    "FK_MEDIAVOLUMESYSTEMDECIMALS_DECIMAL_ID",
    backref="classification"
)