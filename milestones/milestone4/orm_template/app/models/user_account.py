from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Date, Integer
class UserAccount(Base):
    """Represents the UserAccounts table."""
    __table_name__ = "UserAccounts"
    __primary_keys__ = ("user_account_id",)
    user_account_id = Column(
        Integer(type="INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
        unique=True,
    )
    record_timestamp = Column(
        Date(type="DATETIME"),
        nullable=False,
    )
    FK_USERACCOUNT_REGISTERED_USER_ID = Column(
        Integer(type="INT UNSIGNED"),
        nullable=False,
        foreign_key="RegisteredUsers(registered_user_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
    )
    FK_USERACCOUNTS_ACCOUNT_TYPE_ID = Column(
        Integer(type="INT"),
        nullable=False,
        foreign_key="AccountTypes(account_type_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
    )