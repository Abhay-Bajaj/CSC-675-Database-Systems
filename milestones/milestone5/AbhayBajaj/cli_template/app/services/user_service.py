from app.models.model import RegisteredUsers, UserAccounts
 
 
def create_user(username, password_hash, first_name, last_name=None):
    user = RegisteredUsers(username=username, password_hash=password_hash, first_name=first_name, last_name=last_name)
    user.save()
    return user
 
 
def get_user(user_id):
    return RegisteredUsers.get(user_id)
 
 
def get_user_by_username(username):
    matches = RegisteredUsers.query(username=username)
    if len(matches) == 0:
        return None
    return matches[0]
 
 
def list_users():
    return RegisteredUsers.all()
 
 
def update_user_name(user_id, first_name, last_name):
    user = RegisteredUsers.get(user_id)
    if user is None:
        return None
    user.first_name = first_name
    user.last_name = last_name
    user.save()
    return user
 
 
def delete_user(user_id):
    accounts = UserAccounts.query(FK_USERACCOUNT_REGISTERED_USER_ID=user_id)
    if len(accounts) > 0:
        return False
    RegisteredUsers.delete(user_id)
    return True