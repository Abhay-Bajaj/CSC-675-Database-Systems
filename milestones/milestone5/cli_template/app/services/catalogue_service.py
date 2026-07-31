from app.models.media_type import MediaType
from app.models.media_volume_system_class import MediaVolumeSystemClasses
from app.models.media_volume_system_decimal import MediaVolumeSystemDecimals


class CatalogueService:

    @staticmethod
    def list_media_types():
        return MediaType.all()

    @staticmethod
    def get_media_type(media_type_id):
        return MediaType.get(media_type_id)

    @staticmethod
    def list_classes():
        return MediaVolumeSystemClasses.all()

    @staticmethod
    def get_class(class_id):
        return MediaVolumeSystemClasses.get(class_id)

    @staticmethod
    def list_classifications():
        return MediaVolumeSystemDecimals.all()

    @staticmethod
    def get_classification(decimal_id):
        return MediaVolumeSystemDecimals.get(decimal_id)

    @staticmethod
    def get_classifications_by_class(class_id):
        return MediaVolumeSystemDecimals.query(
            FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID=class_id
        )