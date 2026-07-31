from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String
class RegisteredUser(Base):
    """Represents the RegisteredUsers table."""
    __table_name__ = "RegisteredUsers"
    __primary_keys__ = ("registered_user_id",)
    registered_user_id = Column(
        Integer(type="INT UNSIGNED"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
        unique=True,
    )
    username = Column(
        String(type="VARCHAR", length=50),
        nullable=False,
        unique=True,
    )
    password_hash = Column(
        String(type="VARCHAR", length=255),
        nullable=False,
    )
    first_name = Column(
        String(type="VARCHAR", length=50),
        nullable=False,
    )
    last_name = Column(
        String(type="VARCHAR", length=50),
        nullable=True,
    )