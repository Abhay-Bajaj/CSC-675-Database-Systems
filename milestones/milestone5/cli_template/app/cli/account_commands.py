from app.services import account_service


def print_account(account):
    print(
        "  account id:", account.user_account_id,
        "| user id:", account.FK_USERACCOUNT_REGISTERED_USER_ID,
        "| type id:", account.FK_USERACCOUNTS_ACCOUNT_TYPE_ID,
        "| created:", account.record_timestamp
    )


def create_account():
    user_id = int(input("Registered user id: "))
    account_type_id = int(input("Account type id: "))

    account = account_service.create_account(
        user_id,
        account_type_id
    )

    if account is None:
        print("Account could not be created.")
        return

    print("Created account:")
    print_account(account)


def find_account():
    account_id = int(input("Account id: "))
    account = account_service.get_account(account_id)

    if account is None:
        print("No account with that id.")
        return

    print_account(account)


def list_accounts_for_user():
    user_id = int(input("Registered user id: "))
    accounts = account_service.list_accounts_for_user(user_id)

    if len(accounts) == 0:
        print("No accounts found for that user.")
        return

    for account in accounts:
        print_account(account)


def delete_account():
    account_id = int(input("Account id: "))
    result = account_service.delete_account(account_id)

    if result is False:
        print("Account could not be deleted.")
        return

    print("Deleted account", account_id)


def show_account_menu():
    while True:
        print("")
        print("===== Accounts =====")
        print("1. Create account")
        print("2. Find account by id")
        print("3. List accounts for user")
        print("4. Delete account")
        print("0. Return to main menu")

        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                break

            if choice == "1":
                create_account()

            elif choice == "2":
                find_account()

            elif choice == "3":
                list_accounts_for_user()

            elif choice == "4":
                delete_account()

            else:
                print("Not a valid option")

        except ValueError:
            print("Please enter a number for ids")

        except Exception as error:
            print("Error:", error)
