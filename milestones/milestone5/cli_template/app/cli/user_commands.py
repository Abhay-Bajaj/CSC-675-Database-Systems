from app.services import user_service


def print_user(user):
    print(
        "  id:", user.registered_user_id,
        "| username:", user.username,
        "| name:", user.first_name, user.last_name
    )


def create_user():
    username = input("Username: ").strip()
    password_hash = input("Password hash: ").strip()
    first_name = input("First name: ").strip()
    last_name = input("Last name (optional): ").strip()

    if last_name == "":
        last_name = None

    user = user_service.create_user(
        username,
        password_hash,
        first_name,
        last_name
    )

    print("Created user with id", user.registered_user_id)


def list_users():
    users = user_service.list_users()

    if len(users) == 0:
        print("No users found.")
        return

    for user in users:
        print_user(user)


def find_user_by_id():
    user_id = int(input("User id: "))
    user = user_service.get_user(user_id)

    if user is None:
        print("No user with that id.")
        return

    print_user(user)


def find_user_by_username():
    username = input("Username: ").strip()
    user = user_service.get_user_by_username(username)

    if user is None:
        print("No user with that username.")
        return

    print_user(user)


def update_user():
    user_id = int(input("User id: "))
    first_name = input(
        "New first name (leave blank to keep current): "
    ).strip()
    last_name = input(
        "New last name (leave blank to keep current): "
    ).strip()

    if first_name == "":
        first_name = None

    if last_name == "":
        last_name = None

    user = user_service.update_user(
        user_id,
        first_name=first_name,
        last_name=last_name
    )

    if user is None:
        print("No user with that id.")
        return

    print("Updated user:")
    print_user(user)


def delete_user():
    user_id = int(input("User id: "))
    deleted = user_service.delete_user(user_id)

    if deleted:
        print("Deleted user", user_id)
    else:
        print("User could not be deleted.")


def show_user_menu():
    while True:
        print("")
        print("===== Users =====")
        print("1. Create user")
        print("2. List users")
        print("3. Find user by id")
        print("4. Find user by username")
        print("5. Update user")
        print("6. Delete user")
        print("0. Return to main menu")

        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                break

            if choice == "1":
                create_user()

            elif choice == "2":
                list_users()

            elif choice == "3":
                find_user_by_id()

            elif choice == "4":
                find_user_by_username()

            elif choice == "5":
                update_user()

            elif choice == "6":
                delete_user()

            else:
                print("Not a valid option")

        except ValueError:
            print("Please enter a number for ids")

        except Exception as error:
            print("Error:", error)
