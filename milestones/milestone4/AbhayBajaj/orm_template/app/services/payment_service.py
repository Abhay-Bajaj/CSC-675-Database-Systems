# payment_service.py
#
# Owner: Abhay
#
# Public backend API for everything payment related. Callers (and the milestone 5
# CLI) use these functions instead of touching models, the ORM, or SQL directly.
#
# Operations:
#   - add_payment_method .......... store a new card for a user account
#   - get_payment_method .......... fetch one payment method by id
#   - list_payment_methods ........ all payment methods for an account
#   - set_default_payment_method .. make one card the default (only one allowed)
#   - get_default_payment_method .. the account's current default card
#   - create_transaction .......... charge a payment method
#   - get_transaction_history ..... all transactions for a payment method
#
# There is NO raw SQL here -- persistence is fully hidden behind the models.

from datetime import datetime

from app.models.model import UserAccounts
from app.models.user_account_payment import UserAccountPayments
from app.models.account_payment_transaction import AccountPaymentTransactions


def _now():
    """Current timestamp formatted for a MySQL DATETIME column."""
    return datetime.now().strftime("%Y-%m-%d %H:%M:%S")


# ---------------------------------------------------------------------------
# Payment methods
# ---------------------------------------------------------------------------

def add_payment_method(user_account_id, card_type, encrypted_card_number,
                       expiration_month, expiration_year, make_default=False):
    """Store a new payment method for an existing user account.

    The very first card added to an account automatically becomes the default.
    Any later card becomes the default only if ``make_default`` is True.

    Raises:
        ValueError: if the user account does not exist.
    """
    account = UserAccounts.get(user_account_id)
    if account is None:
        raise ValueError("Cannot add a payment method for unknown user account: %s" % user_account_id)

    existing = UserAccountPayments.query(FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=user_account_id)
    should_default = make_default or len(existing) == 0

    payment = UserAccountPayments(
        card_type=card_type,
        encrypted_card_number=encrypted_card_number,
        expiration_month=expiration_month,
        expiration_year=expiration_year,
        is_default=0,
        record_timestamp=_now(),
        FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=user_account_id,
    )
    payment.save()

    if should_default:
        # Routes through set_default_payment_method so the "only one default"
        # rule is enforced in exactly one place.
        return set_default_payment_method(payment.payment_id)
    return payment


def get_payment_method(payment_id):
    """Return one payment method by its id, or None if it does not exist."""
    return UserAccountPayments.get(payment_id)


def list_payment_methods(user_account_id):
    """Return every payment method belonging to a user account."""
    return UserAccountPayments.query(FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=user_account_id)


def set_default_payment_method(payment_id):
    """Make ``payment_id`` the default card for its account.

    Enforces the business rule that an account has AT MOST ONE default payment
    method: every other card on the same account is cleared, then this one is set.

    Raises:
        ValueError: if the payment method does not exist.
    """
    payment = UserAccountPayments.get(payment_id)
    if payment is None:
        raise ValueError("No payment method with id %s" % payment_id)

    account_id = payment.FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID
    for card in UserAccountPayments.query(FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=account_id):
        desired = 1 if card.payment_id == payment_id else 0
        if int(card.is_default) != desired:
            card.is_default = desired
            card.save()

    # Return a fresh copy so the caller sees is_default = 1.
    return UserAccountPayments.get(payment_id)


def get_default_payment_method(user_account_id):
    """Return the account's default payment method, or None if there is none."""
    matches = UserAccountPayments.query(
        FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID=user_account_id, is_default=1)
    if len(matches) == 0:
        return None
    return matches[0]


# ---------------------------------------------------------------------------
# Transactions
# ---------------------------------------------------------------------------

def create_transaction(payment_id, payment_amount, confirmation_number):
    """Record a charge against an existing payment method.

    ``transaction_num`` is a per-payment sequence number, computed as one more
    than the highest existing transaction for that payment method.

    Because AccountPaymentTransactions has a natural composite key (no
    auto-increment surrogate), the row is written through the ORM's explicit
    insert path -- save() cannot distinguish insert from update here.

    Raises:
        ValueError: if the payment method does not exist.
    """
    payment = UserAccountPayments.get(payment_id)
    if payment is None:
        raise ValueError("Cannot create a transaction for unknown payment method: %s" % payment_id)

    existing = get_transaction_history(payment_id)
    next_num = max([int(t.transaction_num) for t in existing], default=0) + 1

    transaction = AccountPaymentTransactions(
        payment_id=payment_id,
        transaction_num=next_num,
        confirmation_number=confirmation_number,
        payment_datetime=_now(),
        payment_amount=payment_amount,
        FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID=payment_id,
    )
    transaction._insert()
    return transaction


def get_transaction_history(payment_id):
    """Return every transaction recorded against a payment method."""
    return AccountPaymentTransactions.query(
        FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID=payment_id)
