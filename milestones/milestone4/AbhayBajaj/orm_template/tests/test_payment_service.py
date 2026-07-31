# test_payment_service.py
#
# Owner: Abhay
#
# Integration tests for the payment service and its models. Covers:
#   - payment creation and retrieval,
#   - the "only one default payment method" rule,
#   - the transaction <-> payment (account) relationship,
#   - commit and rollback behaviour.
#
# Run:  python3 tests/test_payment_service.py   (needs a reachable MySQL + seed data)

import sys

from tests._harness import SkipTest, db_available, scalar, run

from app.orm.connection import MySQL
from app.services import payment_service
from app.models.user_account_payment import UserAccountPayments
from app.models.account_payment_transaction import AccountPaymentTransactions


def _some_account_id():
    """Return an existing user_account_id from the seeded database, or skip."""
    account_id = scalar("SELECT user_account_id FROM UserAccounts LIMIT 1")
    if account_id is None:
        raise SkipTest("no UserAccounts rows to test against")
    return account_id


def _cleanup_payment(payment_id):
    """Best-effort teardown. Transactions use a composite key, so they are removed
    with a direct statement here (test teardown only, never in the services)."""
    try:
        MySQL.execute(
            "DELETE FROM AccountPaymentTransactions WHERE FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID = %s",
            [payment_id], commit=True)
        UserAccountPayments.delete(payment_id)
    except Exception as error:
        print("   (cleanup warning: %s)" % error)


def test_create_and_retrieve_payment():
    """A payment method can be created and then read back with the same data."""
    if not db_available():
        raise SkipTest("database not reachable")
    account_id = _some_account_id()

    payment = payment_service.add_payment_method(
        account_id, "VISA", "enc-4111111111111111", 12, 2030)
    try:
        assert payment.payment_id is not None, "new payment should have an id"

        fetched = payment_service.get_payment_method(payment.payment_id)
        assert fetched is not None, "payment method should be retrievable"
        assert fetched.card_type == "VISA", "card_type should round-trip"
        assert int(fetched.FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID) == int(account_id)
    finally:
        _cleanup_payment(payment.payment_id)


def test_only_one_default_payment():
    """Setting a new default clears the previous default for the same account."""
    if not db_available():
        raise SkipTest("database not reachable")
    account_id = _some_account_id()

    first = payment_service.add_payment_method(
        account_id, "VISA", "enc-a", 1, 2031, make_default=True)
    second = payment_service.add_payment_method(
        account_id, "AMEX", "enc-b", 2, 2032, make_default=True)
    try:
        # After the second card becomes default, exactly one default must exist
        # for this account, and it must be the second card.
        cards = payment_service.list_payment_methods(account_id)
        defaults = [c for c in cards if int(c.is_default) == 1]
        assert len(defaults) == 1, "an account must have exactly one default card"
        assert defaults[0].payment_id == second.payment_id, "newest default should win"

        refetched_first = payment_service.get_payment_method(first.payment_id)
        assert int(refetched_first.is_default) == 0, "old default must be cleared"
    finally:
        _cleanup_payment(first.payment_id)
        _cleanup_payment(second.payment_id)


def test_transaction_belongs_to_payment():
    """Transactions created for a payment method are retrievable as that
    payment's history and carry the correct foreign key back to it."""
    if not db_available():
        raise SkipTest("database not reachable")
    account_id = _some_account_id()

    payment = payment_service.add_payment_method(
        account_id, "VISA", "enc-c", 6, 2033)
    try:
        t1 = payment_service.create_transaction(payment.payment_id, 9.99, "CONF-A-%d" % payment.payment_id)
        t2 = payment_service.create_transaction(payment.payment_id, 19.99, "CONF-B-%d" % payment.payment_id)

        # transaction_num is a per-payment sequence.
        assert t1.transaction_num == 1, "first transaction should be number 1"
        assert t2.transaction_num == 2, "second transaction should be number 2"

        history = payment_service.get_transaction_history(payment.payment_id)
        assert len(history) == 2, "history should hold both transactions"
        for t in history:
            assert int(t.FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID) == int(payment.payment_id), \
                "each transaction must point back to its payment method"
    finally:
        _cleanup_payment(payment.payment_id)


def test_commit_persists_across_connections():
    """A committed write is visible from a brand-new connection (proves commit)."""
    if not db_available():
        raise SkipTest("database not reachable")
    account_id = _some_account_id()

    payment = payment_service.add_payment_method(
        account_id, "VISA", "enc-commit", 3, 2034)
    try:
        # Read through a fresh connection via the ORM's execute helper.
        found = scalar(
            "SELECT payment_id FROM UserAccountPayments WHERE payment_id = %s",
            [payment.payment_id])
        assert found is not None, "committed payment should be visible to a new connection"
    finally:
        _cleanup_payment(payment.payment_id)


def test_rollback_on_duplicate_confirmation():
    """A failing write (duplicate unique confirmation_number) is rolled back and
    leaves no partial row behind -- demonstrating rollback behaviour."""
    if not db_available():
        raise SkipTest("database not reachable")
    account_id = _some_account_id()

    payment = payment_service.add_payment_method(
        account_id, "VISA", "enc-rollback", 4, 2035)
    conf = "DUP-CONF-%d" % payment.payment_id
    try:
        payment_service.create_transaction(payment.payment_id, 5.00, conf)

        # Second insert reuses the unique confirmation_number -> must raise.
        raised = False
        try:
            payment_service.create_transaction(payment.payment_id, 6.00, conf)
        except Exception:
            raised = True
        assert raised, "duplicate confirmation_number should raise"

        # Only the first transaction should exist; the failed one rolled back.
        history = payment_service.get_transaction_history(payment.payment_id)
        assert len(history) == 1, "rolled-back transaction must not persist"
    finally:
        _cleanup_payment(payment.payment_id)


TESTS = [
    ("payment creation and retrieval", test_create_and_retrieve_payment),
    ("only one default payment method", test_only_one_default_payment),
    ("transaction/account relationship", test_transaction_belongs_to_payment),
    ("commit persists across connections", test_commit_persists_across_connections),
    ("rollback on failed transaction", test_rollback_on_duplicate_confirmation),
]


if __name__ == "__main__":
    sys.exit(run(TESTS))
