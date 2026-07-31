"""Service operations for UserSession records."""

from datetime import datetime

from app.models.user_session import UserSession


def create_session(
    session_num,
    session_key,
    user_account_id,
    expiration_timestamp,
    login_timestamp=None,
):
    """Create and save a new user session."""
    if login_timestamp is None:
        login_timestamp = datetime.now()

    session = UserSession(
        session_num=session_num,
        session_key=session_key,
        login_timestamp=login_timestamp,
        logout_timestamp=None,
        expiration_timestamp=expiration_timestamp,
        FK_USERSESSIONS_USER_ACCOUNT_ID=user_account_id,
    )
    session.save()
    return session


def get_session(session_num, user_account_id):
    """Return one session using its composite primary key."""
    return UserSession.get(session_num, user_account_id)


def list_sessions_for_account(user_account_id):
    """Return all sessions belonging to one user account."""
    return UserSession.query(
        FK_USERSESSIONS_USER_ACCOUNT_ID=user_account_id
    )


def logout_session(session_num, user_account_id, logout_timestamp=None):
    """Set a session's logout timestamp."""
    session = get_session(session_num, user_account_id)

    if session is None:
        return None

    if logout_timestamp is None:
        logout_timestamp = datetime.now()

    session.logout_timestamp = logout_timestamp
    session.save()
    return session


def list_active_sessions(current_time=None):
    """Return sessions that are logged in and not expired."""
    if current_time is None:
        current_time = datetime.now()

    return [
        session
        for session in UserSession.all()
        if session.logout_timestamp is None
        and session.expiration_timestamp > current_time
    ]


def list_expired_sessions(current_time=None):
    """Return sessions whose expiration time has passed."""
    if current_time is None:
        current_time = datetime.now()

    return [
        session
        for session in UserSession.all()
        if session.expiration_timestamp <= current_time
    ]


def expire_old_sessions(current_time=None):
    """Log out expired sessions that are still active."""
    if current_time is None:
        current_time = datetime.now()

    expired_sessions = list_expired_sessions(current_time)
    updated_sessions = []

    for session in expired_sessions:
        if session.logout_timestamp is None:
            session.logout_timestamp = current_time
            session.save()
            updated_sessions.append(session)

    return updated_sessions


def delete_session(session_num, user_account_id):
    """Delete one session using its composite primary key."""
    session = get_session(session_num, user_account_id)

    if session is None:
        return False

    UserSession.delete(session_num, user_account_id)
    return True
