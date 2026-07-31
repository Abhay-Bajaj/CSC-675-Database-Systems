from datetime import datetime
from app.models.model import RegisteredUsers, UserAccounts
 
 
def create_account(user_id, account_type_id):
    user = RegisteredUsers.get(user_id)
    if user is None:
        return None
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    account = UserAccounts(record_timestamp=now, FK_USERACCOUNT_REGISTERED_USER_ID=user_id, FK_USERACCOUNTS_ACCOUNT_TYPE_ID=account_type_id)
    account.save()
    return account
 
 
def get_account(account_id):
    return UserAccounts.get(account_id)
 
 
def list_accounts_for_user(user_id):
    return UserAccounts.query(FK_USERACCOUNT_REGISTERED_USER_ID=user_id)
 
 
def delete_account(account_id):
    UserAccounts.delete(account_id)
 
 