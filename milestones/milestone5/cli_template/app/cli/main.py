from app.services import user_service
from app.services import account_service
from app.cli.media_commands import show_media_menu
from app.cli.catalogue_commands import show_catalogue_menu


def print_user(user):
    print(
        "  id:", user.registered_user_id,
        "| username:", user.username,
        "| name:", user.first_name, user.last_name
    )


def print_account(account):
    print(
        "  account id:", account.user_account_id,
        "| user id:", account.FK_USERACCOUNT_REGISTERED_USER_ID,
        "| type id:", account.FK_USERACCOUNTS_ACCOUNT_TYPE_ID,
        "| created:", account.record_timestamp
    )


def show_menu():
    print("")
    print("===== digitallib =====")
    print("1. Create a user")
    print("2. List all users")
    print("3. Look up a user and their accounts")
    print("4. Update a user's name")
    print("5. Create an account for a user")
    print("6. Delete an account")
    print("7. Delete a user")
    print("8. Media menu")
    print("9. Catalogue menu")
    print("0. Quit")


def main():
    while True:
        show_menu()
        choice = input("Pick an option: ").strip()

        if choice == "0":
            print("Goodbye!")
            break

        try:
            if choice == "1":
                username = input("Username: ")
                password_hash = input("Password hash: ")
                first_name = input("First name: ")
                last_name = input("Last name: ")

                if last_name == "":
                    last_name = None

                user = user_service.create_user(
                    username,
                    password_hash,
                    first_name,
                    last_name
                )

                print("Created user with id", user.registered_user_id)

            elif choice == "2":
                users = user_service.list_users()

                if len(users) == 0:
                    print("No users yet.")

                for user in users:
                    print_user(user)

            elif choice == "3":
                user_id = int(input("User id: "))
                user = user_service.get_user(user_id)

                if user is None:
                    print("No user with that id")
                else:
                    print_user(user)

                    accounts = account_service.list_accounts_for_user(user_id)

                    print("This user has", len(accounts), "accounts:")

                    for account in accounts:
                        print_account(account)

            elif choice == "4":
                user_id = int(input("User id: "))
                first_name = input("New first name: ")
                last_name = input("New last name: ")

                user = user_service.update_user_name(
                    user_id,
                    first_name,
                    last_name
                )

                if user is None:
                    print("No user with that id.")
                else:
                    print("Updated user:")
                    print_user(user)

            elif choice == "5":
                user_id = int(input("User id: "))
                account_type_id = int(input("Account type id: "))

                account = account_service.create_account(
                    user_id,
                    account_type_id
                )

                if account is None:
                    print("No user with that id, no account was made")
                else:
                    print("Created account with id", account.user_account_id)

            elif choice == "6":
                account_id = int(input("Account id: "))
                account_service.delete_account(account_id)
                print("Deleted account", account_id)

            elif choice == "7":
                user_id = int(input("User id: "))
                ok = user_service.delete_user(user_id)

                if ok:
                    print("Deleted user", user_id)
                else:
                    print("That user still has accounts, delete those first")

            elif choice == "8":
                show_media_menu()

            elif choice == "9":
                show_catalogue_menu()

            else:
                print("Not a valid option")

        except ValueError:
            print("Please enter a number for ids")

        except Exception as error:
            print("Error:", error)


if __name__ == "__main__":
    main()