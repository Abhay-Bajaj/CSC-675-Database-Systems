from app.cli.account_commands import show_account_menu
from app.cli.catalogue_commands import show_catalogue_menu
from app.cli.media_commands import show_media_menu
from app.cli.session_commands import show_session_menu
from app.cli.user_commands import show_user_menu


def show_menu():
    print("")
    print("===== Digital Media Library =====")
    print("1. Users")
    print("2. Accounts")
    print("3. Sessions")
    print("4. Media")
    print("5. Catalogue")
    print("0. Quit")


def main():
    while True:
        show_menu()
        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                print("Goodbye!")
                break

            if choice == "1":
                show_user_menu()

            elif choice == "2":
                show_account_menu()

            elif choice == "3":
                show_session_menu()

            elif choice == "4":
                show_media_menu()

            elif choice == "5":
                show_catalogue_menu()

            else:
                print("Not a valid option")

        except ValueError as error:
            print("Error:", error)

        except Exception as error:
            print("Error:", error)


if __name__ == "__main__":
    main()
