# test_cli.py
#
# Owner: Abhay
#
# Unit tests for the payment and media-access CLI command modules.
#
# These tests exercise the CLI layer in isolation: the service layer is replaced
# with mocks and input() is scripted, so NO database is required. They verify the
# thing the CLI is actually responsible for:
#
#   - user input is parsed into the correct types (ids -> int, amount -> float),
#   - the correct service method is called with the correct arguments,
#   - the sub-menu routes each option to the right workflow.
#
# Run:  python3 -m unittest tests.test_cli      (from the cli_template directory)
#   or: python3 tests/test_cli.py

import os
import sys
import unittest
from types import SimpleNamespace
from unittest import mock

# Make `import app...` work when this file is run directly.
PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if PROJECT_ROOT not in sys.path:
    sys.path.insert(0, PROJECT_ROOT)

from app.cli import payment_commands
from app.cli import access_commands


def scripted_input(answers):
    """Return a fake input() that yields the given answers in order."""
    supply = iter(answers)

    def fake_input(prompt=""):
        return next(supply)

    return fake_input


def fake_payment(**overrides):
    """A stand-in payment object with the attributes the printers read."""
    data = dict(
        payment_id=1, FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=5,
        card_type="VISA", encrypted_card_number="enc-x",
        expiration_month=12, expiration_year=2030, is_default=1)
    data.update(overrides)
    return SimpleNamespace(**data)


def fake_transaction(**overrides):
    data = dict(payment_id=1, transaction_num=1, payment_amount=9.99,
                confirmation_number="CONF-1", payment_datetime="2026-01-01 00:00:00")
    data.update(overrides)
    return SimpleNamespace(**data)


def fake_event(**overrides):
    data = dict(access_event_id=1, FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID=5,
                FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID=9, access_type="VIEW",
                access_status="SUCCESS", access_timestamp="2026-01-01 00:00:00")
    data.update(overrides)
    return SimpleNamespace(**data)


class PaymentCommandsTest(unittest.TestCase):

    def test_add_payment_method_parses_input_and_sets_default(self):
        answers = ["5", "VISA", "enc-4111", "12", "2030", "y"]
        with mock.patch.object(payment_commands, "payment_service") as service:
            service.add_payment_method.return_value = fake_payment()
            with mock.patch("builtins.input", scripted_input(answers)):
                payment_commands.add_payment_method()

        service.add_payment_method.assert_called_once_with(
            5, "VISA", "enc-4111", 12, 2030, make_default=True)

    def test_add_payment_method_default_flag_false_when_not_yes(self):
        answers = ["5", "VISA", "enc-4111", "1", "2028", "n"]
        with mock.patch.object(payment_commands, "payment_service") as service:
            service.add_payment_method.return_value = fake_payment(is_default=0)
            with mock.patch("builtins.input", scripted_input(answers)):
                payment_commands.add_payment_method()

        service.add_payment_method.assert_called_once_with(
            5, "VISA", "enc-4111", 1, 2028, make_default=False)

    def test_change_default_calls_set_default(self):
        with mock.patch.object(payment_commands, "payment_service") as service:
            service.set_default_payment_method.return_value = fake_payment()
            with mock.patch("builtins.input", scripted_input(["7"])):
                payment_commands.change_default_payment_method()

        service.set_default_payment_method.assert_called_once_with(7)

    def test_record_transaction_parses_amount_as_float(self):
        answers = ["3", "19.95", "CONF-42"]
        with mock.patch.object(payment_commands, "payment_service") as service:
            service.create_transaction.return_value = fake_transaction()
            with mock.patch("builtins.input", scripted_input(answers)):
                payment_commands.record_transaction()

        service.create_transaction.assert_called_once_with(3, 19.95, "CONF-42")

    def test_menu_routes_option_to_workflow_then_exits(self):
        with mock.patch.object(payment_commands, "add_payment_method") as action:
            with mock.patch("builtins.input", scripted_input(["1", "0"])):
                payment_commands.run()
        action.assert_called_once()


class AccessCommandsTest(unittest.TestCase):

    def test_record_access_event_defaults_status_to_success(self):
        answers = ["5", "9", "VIEW", ""]  # blank status -> SUCCESS
        with mock.patch.object(access_commands, "access_service") as service:
            service.record_access_event.return_value = fake_event()
            with mock.patch("builtins.input", scripted_input(answers)):
                access_commands.record_access_event()

        service.record_access_event.assert_called_once_with(5, 9, "VIEW", "SUCCESS")

    def test_record_access_event_keeps_explicit_status(self):
        answers = ["5", "9", "DOWNLOAD", "DENIED"]
        with mock.patch.object(access_commands, "access_service") as service:
            service.record_access_event.return_value = fake_event(access_status="DENIED")
            with mock.patch("builtins.input", scripted_input(answers)):
                access_commands.record_access_event()

        service.record_access_event.assert_called_once_with(5, 9, "DOWNLOAD", "DENIED")

    def test_list_access_events_for_account_calls_service(self):
        with mock.patch.object(access_commands, "access_service") as service:
            service.get_access_history_for_account.return_value = [fake_event()]
            with mock.patch("builtins.input", scripted_input(["5"])):
                access_commands.list_access_events_for_account()

        service.get_access_history_for_account.assert_called_once_with(5)

    def test_menu_routes_option_to_workflow_then_exits(self):
        with mock.patch.object(access_commands, "record_access_event") as action:
            with mock.patch("builtins.input", scripted_input(["1", "0"])):
                access_commands.run()
        action.assert_called_once()


if __name__ == "__main__":
    unittest.main()
