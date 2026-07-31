from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String
class AccountType(Base):
    """Represents the AccountTypes table."""
    __table_name__ = "AccountTypes"
    __primary_keys__ = ("account_type_id",)
    account_type_id = Column(
        Integer(type="INT"),
        primary_key=True,
        nullable=False,
        auto_increment=True,
    )
    type_description = Column(
        String(type="VARCHAR", length=45),
        nullable=False,
        unique=True,
    )
    permission_description = Column(
        String(type="TEXT"),
        nullable=False,
    )