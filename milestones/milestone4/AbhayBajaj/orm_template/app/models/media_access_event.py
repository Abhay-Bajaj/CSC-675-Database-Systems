# media_access_event.py
#
# Owner: Abhay
#
# Maps the `MediaAccessEvents` table (a record that a user account viewed /
# streamed / downloaded a media volume). Mirrors milestone 2 schema.sql exactly.
#
#   access_event_id                        INT AUTO_INCREMENT  (PK)
#   access_type                            VARCHAR(45) NOT NULL   (VIEW / STREAM / DOWNLOAD ...)
#   access_timestamp                       DATETIME    NOT NULL
#   access_status                          VARCHAR(45) NOT NULL   (SUCCESS / DENIED ...)
#   FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID   INT UNSIGNED NOT NULL  -> UserAccounts(user_account_id)
#   FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID   INT UNSIGNED NOT NULL  -> MediaVolumes(media_volume_id)

from app.orm.base import Base
from app.orm.columns import Column
from app.orm.relations import Relation
from app.orm.datatypes import Integer, String, Date
from app.models.model import UserAccounts


class MediaAccessEvents(Base):
    access_event_id = Column(Integer('INT'), primary_key=True, nullable=False, auto_increment=True, default=None)
    access_type = Column(String('VARCHAR', 45), nullable=False, default=None)
    access_timestamp = Column(Date('DATETIME'), nullable=False, default=None)
    access_status = Column(String('VARCHAR', 45), nullable=False, default=None)
    FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID = Column(
        Integer('INT UNSIGNED'), nullable=False,
        foreign_key='UserAccounts(user_account_id)', default=None)
    FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID = Column(
        Integer('INT UNSIGNED'), nullable=False,
        foreign_key='MediaVolumes(media_volume_id)', default=None)


# A user account has many access events. `account.access_events` -> list,
# `event.actor` -> the owning UserAccounts row.
UserAccounts.access_events = Relation(
    UserAccounts, MediaAccessEvents,
    'FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID', backref='actor')
