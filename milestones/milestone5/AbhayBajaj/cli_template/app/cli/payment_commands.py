# payment_commands.py
#
# Owner: Abhay
#
# CLI command module for everything payment related. Every action here goes
# through payment_service -- there is NO SQL and NO direct ORM/model access in
# this file. The architectural flow is:
#
#     payment_commands (CLI)  ->  payment_service  ->  models/ORM  ->  database
#
# Workflows demonstrated:
#   1. Add a payment method
#   2. List payment methods
#   3. Change the default payment method
#   4. Record a transaction
#   5. Show payment history (transactions for a payment method)
#
# The module can be driven from the main menu via run(), or standalone with
#     python -m app.cli.payment_commands

from app.services import payment_service


# ---------------------------------------------------------------------------
# Output helpers
# ---------------------------------------------------------------------------

def print_payment(payment):
    default_flag = "  <-- default" if int(payment.is_default) == 1 else ""
    print("  payment id:", payment.payment_id,
          "| account id:", payment.FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID,
          "| type:", payment.card_type,
          "| card:", payment.encrypted_card_number,
          "| expires:", "%s/%s" % (payment.expiration_month, payment.expiration_year),
          default_flag)


def print_transaction(transaction):
    print("  payment id:", transaction.payment_id,
          "| transaction #:", transaction.transaction_num,
          "| amount:", transaction.payment_amount,
          "| confirmation:", transaction.confirmation_number,
          "| when:", transaction.payment_datetime)


# ---------------------------------------------------------------------------
# Workflows
# ---------------------------------------------------------------------------

def add_payment_method():
    """Workflow 1: store a new card for a user account."""
    user_account_id = int(input("User account id: "))
    card_type = input("Card type (e.g. VISA / MASTERCARD): ")
    encrypted_card_number = input("Card number: ")
    expiration_month = int(input("Expiration month (1-12): "))
    expiration_year = int(input("Expiration year (e.g. 2028): "))
    make_default_raw = input("Make this the default card? (y/n): ").strip().lower()
    make_default = make_default_raw in ("y", "yes")

    payment = payment_service.add_payment_method(
        user_account_id, card_type, encrypted_card_number,
        expiration_month, expiration_year, make_default=make_default)
    print("Added payment method:")
    print_payment(payment)


def list_payment_methods():
    """Workflow 2: show every payment method belonging to a user account."""
    user_account_id = int(input("User account id: "))
    payments = payment_service.list_payment_methods(user_account_id)
    if len(payments) == 0:
        print("This account has no payment methods yet.")
        return
    print("Payment methods for account", user_account_id, ":")
    for payment in payments:
        print_payment(payment)

    default = payment_service.get_default_payment_method(user_account_id)
    if default is None:
        print("No default card is set for this account.")
    else:
        print("Current default is payment id", default.payment_id)


def change_default_payment_method():
    """Workflow 3: make one card the default (only one default is allowed)."""
    payment_id = int(input("Payment id to make default: "))
    payment = payment_service.set_default_payment_method(payment_id)
    print("Default updated. This card is now the default:")
    print_payment(payment)


def record_transaction():
    """Workflow 4: record a charge against an existing payment method."""
    payment_id = int(input("Payment id to charge: "))
    payment_amount = float(input("Amount: "))
    confirmation_number = input("Confirmation number (must be unique): ")
    transaction = payment_service.create_transaction(
        payment_id, payment_amount, confirmation_number)
    print("Recorded transaction:")
    print_transaction(transaction)


def show_payment_history():
    """Workflow 5: list every transaction recorded against a payment method."""
    payment_id = int(input("Payment id: "))
    transactions = payment_service.get_transaction_history(payment_id)
    if len(transactions) == 0:
        print("No transactions for this payment method yet.")
        return
    print("Transaction history for payment id", payment_id, ":")
    for transaction in transactions:
        print_transaction(transaction)


# ---------------------------------------------------------------------------
# Menu
# ---------------------------------------------------------------------------

def show_menu():
    print("")
    print("----- payments -----")
    print("1. Add a payment method")
    print("2. List payment methods for an account")
    print("3. Change the default payment method")
    print("4. Record a transaction")
    print("5. Show payment history")
    print("0. Back")


def run():
    """Run the payment sub-menu. Called from the main CLI or standalone."""
    while True:
        show_menu()
        choice = input("Pick an option: ").strip()

        if choice == "0":
            return

        try:
            if choice == "1":
                add_payment_method()
            elif choice == "2":
                list_payment_methods()
            elif choice == "3":
                change_default_payment_method()
            elif choice == "4":
                record_transaction()
            elif choice == "5":
                show_payment_history()
            else:
                print("Not a valid option")
        except ValueError as error:
            # Bad numeric input, or a service-level validation failure
            # (e.g. unknown account / payment method).
            print("Error:", error)
        except Exception as error:
            print("Error:", error)


if __name__ == "__main__":
    run()
