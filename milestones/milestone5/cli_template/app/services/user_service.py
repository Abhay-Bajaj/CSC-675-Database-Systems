"""Service operations for registered users."""
from app.models.registered_user import RegisteredUser
from app.models.user_account import UserAccount
def create_user(username, password_hash, first_name, last_name=None):
    """Create and save a registered user."""
    existing_user = get_user_by_username(username)
    if existing_user is not None:
        raise ValueError(f"Username already exists: {username}")
    user = RegisteredUser(
        username=username,
        password_hash=password_hash,
        first_name=first_name,
        last_name=last_name,
    )
    user.save()
    return user
def get_user(user_id):
    """Retrieve a registered user by primary key."""
    return RegisteredUser.get(user_id)
def get_user_by_username(username):
    """Retrieve the first registered user matching a username."""
    matches = RegisteredUser.query(username=username)
    return matches[0] if matches else None
def list_users():
    """Return all registered users."""
    return RegisteredUser.all()
def update_user(user_id, first_name=None, last_name=None):
    """Update the name fields of an existing user."""
    user = RegisteredUser.get(user_id)
    if user is None:
        return None
    if first_name is not None:
        user.first_name = first_name
    if last_name is not None:
        user.last_name = last_name
    user.save()
    return user
def delete_user(user_id):
    """Delete a user only when no user account references that user."""
    accounts = UserAccount.query(
        FK_USERACCOUNT_REGISTERED_USER_ID=user_id
    )
    if accounts:
        raise ValueError(
            "The registered user cannot be deleted while an account exists."
        )
    user = RegisteredUser.get(user_id)
    if user is None:
        return False
    RegisteredUser.delete(user_id)
    return True