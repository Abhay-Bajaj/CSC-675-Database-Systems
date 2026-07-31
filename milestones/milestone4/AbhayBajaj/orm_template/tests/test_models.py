from app.models.model import RegisteredUsers, UserAccounts
from app.orm.relations import Relation

#user = RegisteredUsers.get(2)
#print(user.first_name)


#users = RegisteredUsers.all()
#for user in users:
    #print(user.registered_user_id, user.username, user.first_name, user.last_name)

#user = RegisteredUsers.get(1)
#print(user.first_name, user.last_name)

#rows = UserAccounts.join([RegisteredUsers])
#for row in rows:
   # print(row)

#user = RegisteredUsers(username="jared123", password_hash="somehashedpassword", first_name="Jared", last_name="Fanning")
#user.save()

#users = RegisteredUsers.all()
#for user in users:
    #print(user.registered_user_id, user.username, user.first_name, user.last_name)

#clause = RegisteredUsers.where(first_name="Jared", registered_user_id=1)
#print(clause)

#sql = "SELECT * FROM RegisteredUsers" + RegisteredUsers.where(first_name="Jared")
#rows = RegisteredUsers.execute_query(sql, None)
#for row in rows:
    #print(row)

#print(RegisteredUsers.to_sql())

#RegisteredUsers.create()

#user = RegisteredUsers.get(1)
#user.first_name = "ChangedName"
#user.save()
#again = RegisteredUsers.get(1)
#print(again.first_name)

#users = RegisteredUsers.all()
#for user in users:
    #print(user.registered_user_id, user.username, user.first_name, user.last_name)

#matches = RegisteredUsers.query(first_name="Jared")
#for user in matches:
    #print(user.username, user.first_name)

#temp = RegisteredUsers(username="deleteme_temp", password_hash="x", first_name="Temp")
#temp.save()
#new_id = temp.registered_user_id
#print("made throwaway user:", new_id)

#RegisteredUsers.delete(new_id)
#print("after delete:", RegisteredUsers.get(new_id)) 

#print(RegisteredUsers.having(total=5))

#print(RegisteredUsers.group_by("first_name", "last_name"))

RegisteredUsers.accounts = Relation(RegisteredUsers, UserAccounts, 'FK_USERACCOUNT_REGISTERED_USER_ID', backref='user')

user = RegisteredUsers.get(1)
for account in user.accounts:
    print("account id:", account.user_account_id)
    print("back to user:", account.user.username)