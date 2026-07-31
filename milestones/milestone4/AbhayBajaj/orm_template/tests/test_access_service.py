# test_access_service.py
#
# Owner: Abhay
#
# Integration tests for the media access service and its model. Covers:
#   - recording a media access event and reading it back,
#   - retrieving access history for an account and for a media volume,
#   - rejection of invalid access events (validation before persistence).
#
# The invalid-event tests need NO database -- validation happens before any DB
# call, so they run everywhere. The happy-path tests need a reachable MySQL and
# at least one seeded UserAccounts and MediaVolumes row.
#
# Run:  python3 tests/test_access_service.py

import sys

from tests._harness import SkipTest, db_available, scalar, run

from app.services import access_service
from app.models.media_access_event import MediaAccessEvents


def _seed_ids():
    """Return (user_account_id, media_volume_id) from the seeded DB, or skip."""
    account_id = scalar("SELECT user_account_id FROM UserAccounts LIMIT 1")
    media_id = scalar("SELECT media_volume_id FROM MediaVolumes LIMIT 1")
    if account_id is None or media_id is None:
        raise SkipTest("need at least one UserAccounts and one MediaVolumes row")
    return account_id, media_id


# --- invalid access-event rejection (no DB required) -----------------------

def _expect_value_error(fn, message):
    raised = False
    try:
        fn()
    except ValueError:
        raised = True
    assert raised, message


def test_reject_missing_media_volume():
    _expect_value_error(
        lambda: access_service.record_access_event(1, None, "VIEW"),
        "access event without a media volume must be rejected")


def test_reject_missing_access_type():
    _expect_value_error(
        lambda: access_service.record_access_event(1, 1, ""),
        "access event without an access_type must be rejected")


def test_reject_missing_account():
    _expect_value_error(
        lambda: access_service.record_access_event(None, 1, "VIEW"),
        "access event without a user account must be rejected")


def test_reject_unknown_account():
    """A non-existent account id must be rejected (needs DB to prove the lookup)."""
    if not db_available():
        raise SkipTest("database not reachable")
    missing = (scalar("SELECT MAX(user_account_id) FROM UserAccounts") or 0) + 100000
    _expect_value_error(
        lambda: access_service.record_access_event(missing, 1, "VIEW"),
        "access event for an unknown account must be rejected")


# --- happy path (DB required) ----------------------------------------------

def test_record_and_retrieve_access_event():
    if not db_available():
        raise SkipTest("database not reachable")
    account_id, media_id = _seed_ids()

    event = access_service.record_access_event(account_id, media_id, "STREAM")
    try:
        assert event.access_event_id is not None, "recorded event should have an id"

        for_account = access_service.get_access_history_for_account(account_id)
        assert any(e.access_event_id == event.access_event_id for e in for_account), \
            "event should appear in the account's access history"

        for_media = access_service.get_access_history_for_media(media_id)
        assert any(e.access_event_id == event.access_event_id for e in for_media), \
            "event should appear in the media volume's access history"
    finally:
        try:
            MediaAccessEvents.delete(event.access_event_id)
        except Exception as error:
            print("   (cleanup warning: %s)" % error)


TESTS = [
    ("reject access event with no media volume", test_reject_missing_media_volume),
    ("reject access event with no access_type", test_reject_missing_access_type),
    ("reject access event with no account", test_reject_missing_account),
    ("reject access event for unknown account", test_reject_unknown_account),
    ("record and retrieve access event", test_record_and_retrieve_access_event),
]


if __name__ == "__main__":
    sys.exit(run(TESTS))
