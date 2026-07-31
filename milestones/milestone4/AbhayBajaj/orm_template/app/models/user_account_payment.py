# user_account_payment.py
#
# Owner: Abhay
#
# Maps the `UserAccountPayments` table (a stored payment method / card that
# belongs to one user account). Mirrors milestone 2 schema.sql exactly.
#
#   payment_id                              INT AUTO_INCREMENT  (PK)
#   card_type                               VARCHAR(45)  NOT NULL
#   encrypted_card_number                   VARCHAR(255) NOT NULL
#   expiration_month                        INT          NOT NULL
#   expiration_year                         INT          NOT NULL
#   is_default                              TINYINT(1)   NOT NULL  (only one per account)
#   record_timestamp                        DATETIME     NOT NULL
#   FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID  INT UNSIGNED NOT NULL  -> UserAccounts(user_account_id)

from app.orm.base import Base
from app.orm.columns import Column
from app.orm.relations import Relation
from app.orm.datatypes import Integer, String, Date
from app.models.model import UserAccounts


class UserAccountPayments(Base):
    payment_id = Column(Integer('INT'), primary_key=True, nullable=False, auto_increment=True, default=None)
    card_type = Column(String('VARCHAR', 45), nullable=False, default=None)
    encrypted_card_number = Column(String('VARCHAR', 255), nullable=False, default=None)
    expiration_month = Column(Integer('INT'), nullable=False, default=None)
    expiration_year = Column(Integer('INT'), nullable=False, default=None)
    is_default = Column(Integer('TINYINT', 1), nullable=False, default=0)
    record_timestamp = Column(Date('DATETIME'), nullable=False, default=None)
    FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID = Column(
        Integer('INT UNSIGNED'), nullable=False,
        foreign_key='UserAccounts(user_account_id)', default=None)


# A user account owns many payment methods; each payment method points back to
# its account. `account.payments` -> list of UserAccountPayments,
# `payment.account` -> the owning UserAccounts row (lazy loaded).
UserAccounts.payments = Relation(
    UserAccounts, UserAccountPayments,
    'FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID', backref='account')
