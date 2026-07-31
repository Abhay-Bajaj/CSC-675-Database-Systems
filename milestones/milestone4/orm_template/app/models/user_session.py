from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Date, Integer, String
class UserSession(Base):
    """Represents the UserSessions table."""
    __table_name__ = "UserSessions"
    __primary_keys__ = (
        "session_num",
        "FK_USERSESSIONS_USER_ACCOUNT_ID",
    )
    # These columns form one composite primary key.
    session_num = Column(
        Integer(type="INT"),
        primary_key=True,
        nullable=False,
    )
    session_key = Column(
        String(type="VARCHAR", length=45),
        nullable=False,
        unique=True,
    )
    login_timestamp = Column(
        Date(type="DATETIME"),
        nullable=False,
    )
    logout_timestamp = Column(
        Date(type="DATETIME"),
        nullable=True,
    )
    expiration_timestamp = Column(
        Date(type="DATETIME"),
        nullable=False,
    )
    FK_USERSESSIONS_USER_ACCOUNT_ID = Column(
        Integer(type="INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        foreign_key="UserAccounts(user_account_id)",
        on_delete="NO ACTION",
        on_update="NO ACTION",
    )