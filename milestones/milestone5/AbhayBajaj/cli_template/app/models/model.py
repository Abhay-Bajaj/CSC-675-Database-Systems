from app.orm.base import Base
from app.orm.columns import Column
from app.orm.relations import Relation
from app.orm.datatypes import Integer, String, Float, Date

class RegisteredUsers(Base):
    registered_user_id = Column(Integer('INT UNSIGNED'), primary_key=True, nullable=False, auto_increment=True)
    username = Column(String('VARCHAR', 50), nullable=False, unique=True)
    password_hash = Column(String('VARCHAR', 255), nullable=False)
    first_name = Column(String('VARCHAR', 50), nullable=False)
    last_name = Column(String('VARCHAR', 50))

class UserAccounts(Base):
    user_account_id = Column(Integer('INT UNSIGNED'), primary_key=True, nullable=False, auto_increment=True, default=None)
    record_timestamp = Column(Date('DATETIME'), nullable=False, default=None)
    FK_USERACCOUNT_REGISTERED_USER_ID = Column(Integer('INT UNSIGNED'), nullable=False, foreign_key='RegisteredUsers(registered_user_id)', default=None)
    FK_USERACCOUNTS_ACCOUNT_TYPE_ID = Column(Integer('INT'), nullable=False, default=None)

RegisteredUsers.accounts = Relation(RegisteredUsers, UserAccounts, 'FK_USERACCOUNT_REGISTERED_USER_ID', backref='user')
