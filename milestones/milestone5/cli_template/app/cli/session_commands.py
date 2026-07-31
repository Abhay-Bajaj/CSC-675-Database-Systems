from datetime import datetime

from app.services import session_service


def print_session(session):
    print(
        "  session num:", session.session_num,
        "| account id:", session.FK_USERSESSIONS_USER_ACCOUNT_ID,
        "| key:", session.session_key,
        "| login:", session.login_timestamp,
        "| logout:", session.logout_timestamp,
        "| expires:", session.expiration_timestamp
    )


def parse_datetime(prompt):
    value = input(prompt).strip()

    try:
        return datetime.fromisoformat(value)
    except ValueError:
        raise ValueError(
            "Use ISO format, for example 2026-07-31 14:30:00"
        )


def create_session():
    session_num = int(input("Session number: "))
    session_key = input("Session key: ").strip()
    user_account_id = int(input("User account id: "))
    expiration_timestamp = parse_datetime(
        "Expiration timestamp (YYYY-MM-DD HH:MM:SS): "
    )

    session = session_service.create_session(
        session_num=session_num,
        session_key=session_key,
        user_account_id=user_account_id,
        expiration_timestamp=expiration_timestamp
    )

    print("Created session:")
    print_session(session)


def find_session():
    session_num = int(input("Session number: "))
    user_account_id = int(input("User account id: "))

    session = session_service.get_session(
        session_num,
        user_account_id
    )

    if session is None:
        print("No session found.")
        return

    print_session(session)


def list_sessions_for_account():
    user_account_id = int(input("User account id: "))

    sessions = session_service.list_sessions_for_account(
        user_account_id
    )

    if len(sessions) == 0:
        print("No sessions found for that account.")
        return

    for session in sessions:
        print_session(session)


def logout_session():
    session_num = int(input("Session number: "))
    user_account_id = int(input("User account id: "))

    session = session_service.logout_session(
        session_num,
        user_account_id
    )

    if session is None:
        print("No session found.")
        return

    print("Logged out session:")
    print_session(session)


def list_active_sessions():
    sessions = session_service.list_active_sessions()

    if len(sessions) == 0:
        print("No active sessions.")
        return

    for session in sessions:
        print_session(session)


def list_expired_sessions():
    sessions = session_service.list_expired_sessions()

    if len(sessions) == 0:
        print("No expired sessions.")
        return

    for session in sessions:
        print_session(session)


def expire_old_sessions():
    sessions = session_service.expire_old_sessions()

    if len(sessions) == 0:
        print("No expired active sessions needed updating.")
        return

    print("Expired", len(sessions), "session(s).")

    for session in sessions:
        print_session(session)


def delete_session():
    session_num = int(input("Session number: "))
    user_account_id = int(input("User account id: "))

    deleted = session_service.delete_session(
        session_num,
        user_account_id
    )

    if deleted:
        print("Deleted session.")
    else:
        print("No session found.")


def show_session_menu():
    while True:
        print("")
        print("===== Sessions =====")
        print("1. Create session")
        print("2. Find session")
        print("3. List sessions for account")
        print("4. Log out session")
        print("5. List active sessions")
        print("6. List expired sessions")
        print("7. Expire old sessions")
        print("8. Delete session")
        print("0. Return to main menu")

        choice = input("Pick an option: ").strip()

        try:
            if choice == "0":
                break

            if choice == "1":
                create_session()

            elif choice == "2":
                find_session()

            elif choice == "3":
                list_sessions_for_account()

            elif choice == "4":
                logout_session()

            elif choice == "5":
                list_active_sessions()

            elif choice == "6":
                list_expired_sessions()

            elif choice == "7":
                expire_old_sessions()

            elif choice == "8":
                delete_session()

            else:
                print("Not a valid option")

        except ValueError as error:
            print("Error:", error)

        except Exception as error:
            print("Error:", error)
