from datetime import date, datetime

from app.models.media_volume import MediaVolumes
from app.models.media_type import MediaType
from app.models.media_volume_system_decimal import MediaVolumeSystemDecimals
from app.models.model import UserAccounts


class MediaService:

    @staticmethod
    def upload_media(
        media_title,
        file_location,
        user_account_id,
        media_type_id,
        decimal_id,
        channel_id,
        media_description=None,
        upload_date=None,
        record_timestamp=None
    ):
        if not media_title or not media_title.strip():
            raise ValueError("Media title is required")

        if not file_location or not file_location.strip():
            raise ValueError("File location is required")

        if UserAccounts.get(user_account_id) is None:
            raise ValueError("Invalid user account")

        if MediaType.get(media_type_id) is None:
            raise ValueError("Invalid media type")

        if MediaVolumeSystemDecimals.get(decimal_id) is None:
            raise ValueError("Invalid decimal classification")

        duplicate = MediaVolumes.query(
            media_title=media_title.strip(),
            FK_MEDIAVOLUMES_USER_ACCOUNT_ID=user_account_id
        )

        if duplicate:
            raise ValueError("Duplicate media upload")

        media = MediaVolumes(
            media_title=media_title.strip(),
            media_description=media_description,
            file_location=file_location.strip(),
            upload_date=upload_date or date.today(),
            record_timestamp=record_timestamp or datetime.now(),
            FK_MEDIAVOLUMES_USER_ACCOUNT_ID=user_account_id,
            FK_MEDIAVOLUMES_MEDIA_TYPE_ID=media_type_id,
            FK_MEDIAVOLUMESYSTEMDECIMALS_DECIMAL_ID=decimal_id,
            FK_MEDIAVOLUMES_CHANNEL_ID=channel_id
        )

        media.save()
        return media

    @staticmethod
    def get_media(media_volume_id):
        return MediaVolumes.get(media_volume_id)

    @staticmethod
    def list_media():
        return MediaVolumes.all()

    @staticmethod
    def get_media_by_type(media_type_id):
        if MediaType.get(media_type_id) is None:
            raise ValueError("Invalid media type")

        return MediaVolumes.query(
            FK_MEDIAVOLUMES_MEDIA_TYPE_ID=media_type_id
        )

    @staticmethod
    def search_media(media_title):
        if not media_title or not media_title.strip():
            raise ValueError("Search title is required")

        return MediaVolumes.query(
            media_title=media_title.strip()
        )

    @staticmethod
    def update_media(media_volume_id, **changes):
        media = MediaVolumes.get(media_volume_id)

        if media is None:
            raise ValueError("Media not found")

        allowed_fields = {
            "media_title",
            "media_description",
            "file_location",
            "upload_date",
            "FK_MEDIAVOLUMES_MEDIA_TYPE_ID",
            "FK_MEDIAVOLUMESYSTEMDECIMALS_DECIMAL_ID",
            "FK_MEDIAVOLUMES_CHANNEL_ID"
        }

        for field, value in changes.items():
            if field not in allowed_fields:
                raise ValueError(f"Cannot update field: {field}")

            setattr(media, field, value)

        media.record_timestamp = datetime.now()
        media.save()
        return media

    @staticmethod
    def delete_media(media_volume_id):
        media = MediaVolumes.get(media_volume_id)

        if media is None:
            raise ValueError("Media not found")

        MediaVolumes.delete(media_volume_id)
        return True