from unittest.mock import MagicMock, patch

import pytest

from app.services.media_service import MediaService


@patch("app.services.media_service.MediaVolumes.all")
def test_list_media(mock_all):
    mock_all.return_value = ["Media 1", "Media 2"]

    result = MediaService.list_media()

    assert result == ["Media 1", "Media 2"]
    mock_all.assert_called_once()


@patch("app.services.media_service.MediaVolumes.get")
def test_get_media(mock_get):
    expected = MagicMock()
    mock_get.return_value = expected

    result = MediaService.get_media(1)

    assert result is expected
    mock_get.assert_called_once_with(1)


@patch("app.services.media_service.MediaType.get")
@patch("app.services.media_service.MediaVolumes.query")
def test_get_media_by_type(mock_query, mock_type_get):
    mock_type_get.return_value = MagicMock()
    mock_query.return_value = ["Book 1", "Book 2"]

    result = MediaService.get_media_by_type(2)

    assert result == ["Book 1", "Book 2"]
    mock_type_get.assert_called_once_with(2)
    mock_query.assert_called_once_with(
        FK_MEDIAVOLUMES_MEDIA_TYPE_ID=2
    )


@patch("app.services.media_service.MediaType.get")
def test_get_media_by_invalid_type(mock_type_get):
    mock_type_get.return_value = None

    with pytest.raises(ValueError, match="Invalid media type"):
        MediaService.get_media_by_type(999)


@patch("app.services.media_service.MediaVolumes.query")
def test_search_media(mock_query):
    mock_query.return_value = ["The Matrix"]

    result = MediaService.search_media("  The Matrix  ")

    assert result == ["The Matrix"]
    mock_query.assert_called_once_with(media_title="The Matrix")


def test_search_media_requires_title():
    with pytest.raises(ValueError, match="Search title is required"):
        MediaService.search_media("   ")


@patch("app.services.media_service.MediaVolumes.get")
def test_update_missing_media(mock_get):
    mock_get.return_value = None

    with pytest.raises(ValueError, match="Media not found"):
        MediaService.update_media(999, media_title="Updated")


@patch("app.services.media_service.MediaVolumes.get")
def test_update_rejects_invalid_field(mock_get):
    mock_get.return_value = MagicMock()

    with pytest.raises(ValueError, match="Cannot update field"):
        MediaService.update_media(1, invalid_field="wrong")

@patch("app.services.media_service.MediaVolumes.delete")
@patch("app.services.media_service.MediaVolumes.get")
def test_delete_media(mock_get, mock_delete):
    mock_get.return_value = MagicMock()

    result = MediaService.delete_media(1)

    assert result is True
    mock_get.assert_called_once_with(1)
    mock_delete.assert_called_once_with(1)


@patch("app.services.media_service.MediaVolumes.get")
def test_delete_missing_media(mock_get):
    mock_get.return_value = None

    with pytest.raises(ValueError, match="Media not found"):
        MediaService.delete_media(999)