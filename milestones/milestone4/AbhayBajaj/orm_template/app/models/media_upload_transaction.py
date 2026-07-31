# media_upload_transaction.py
#
# Owner: Abhay
#
# Maps the `MediaUploadTransactions` table (a record that a user account uploaded
# a media volume, and the status of that upload). This table was added as part of
# Abhay's milestone 3 business requirements, so it is included in the final schema.
#
#   upload_transaction_id                         INT UNSIGNED AUTO_INCREMENT  (PK)
#   upload_timestamp                              DATETIME     NOT NULL
#   upload_status                                 VARCHAR(45)  NOT NULL
#   record_timestamp                              DATETIME     NOT NULL
#   FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID    INT UNSIGNED NOT NULL  -> UserAccounts(user_account_id)
#   FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID    INT UNSIGNED NOT NULL  -> MediaVolumes(media_volume_id)

from app.orm.base import Base
from app.orm.columns import Column
from app.orm.relations import Relation
from app.orm.datatypes import Integer, String, Date
from app.models.model import UserAccounts


class MediaUploadTransactions(Base):
    upload_transaction_id = Column(Integer('INT UNSIGNED'), primary_key=True, nullable=False, auto_increment=True, default=None)
    upload_timestamp = Column(Date('DATETIME'), nullable=False, default=None)
    upload_status = Column(String('VARCHAR', 45), nullable=False, default=None)
    record_timestamp = Column(Date('DATETIME'), nullable=False, default=None)
    FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID = Column(
        Integer('INT UNSIGNED'), nullable=False,
        foreign_key='UserAccounts(user_account_id)', default=None)
    FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID = Column(
        Integer('INT UNSIGNED'), nullable=False,
        foreign_key='MediaVolumes(media_volume_id)', default=None)


# A user account has many upload transactions. `account.uploads` -> list,
# `upload.uploader` -> the owning UserAccounts row.
UserAccounts.uploads = Relation(
    UserAccounts, MediaUploadTransactions,
    'FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID', backref='uploader')
