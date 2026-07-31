from unittest.mock import patch, MagicMock

from app.services.catalogue_service import CatalogueService


@patch("app.services.catalogue_service.MediaType.all")
def test_list_media_types(mock_all):
    mock_all.return_value = ["Book", "Movie"]

    result = CatalogueService.list_media_types()

    assert result == ["Book", "Movie"]
    mock_all.assert_called_once()


@patch("app.services.catalogue_service.MediaType.get")
def test_get_media_type(mock_get):
    expected = MagicMock()
    mock_get.return_value = expected

    result = CatalogueService.get_media_type(1)

    assert result is expected
    mock_get.assert_called_once_with(1)


@patch("app.services.catalogue_service.MediaVolumeSystemClasses.all")
def test_list_classes(mock_all):
    mock_all.return_value = ["000", "100"]

    result = CatalogueService.list_classes()

    assert result == ["000", "100"]
    mock_all.assert_called_once()


@patch("app.services.catalogue_service.MediaVolumeSystemDecimals.query")
def test_get_classifications_by_class(mock_query):
    mock_query.return_value = ["005.1", "005.2"]

    result = CatalogueService.get_classifications_by_class(1)

    assert result == ["005.1", "005.2"]
    mock_query.assert_called_once_with(
        FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID=1
    )
    