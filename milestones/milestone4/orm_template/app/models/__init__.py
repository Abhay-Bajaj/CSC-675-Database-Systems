"""
This file just brings all my model classes together in one place.
So instead of importing each model file one by one somewhere else in the project,
I can just do "from app.models import RegisteredUser" and it works.
"""
from app.models.registered_user import RegisteredUser
from app.models.account_type import AccountType
from app.models.user_account import UserAccount
from app.models.user_session import UserSession
__all__ = [
    "RegisteredUser",
    "AccountType",
    "UserAccount",
    "UserSession",
]