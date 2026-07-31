# account_payment_transaction.py
#
# Owner: Abhay
#
# Maps the `AccountPaymentTransactions` table (an individual charge made against
# a stored payment method). Mirrors milestone 2 schema.sql exactly, including the
# composite primary key.
#
#   payment_id                                 INT UNSIGNED NOT NULL  \
#   transaction_num                            INT          NOT NULL   } composite PK
#   FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID   INT          NOT NULL  /  -> UserAccountPayments(payment_id)
#   confirmation_number                        VARCHAR(45)  NOT NULL UNIQUE
#   payment_datetime                           DATETIME     NOT NULL
#   payment_amount                             DECIMAL      NOT NULL
#
# NOTE ON THE COMPOSITE KEY:
# This table uses a natural composite key, not an auto-increment surrogate.
# Because every key column is supplied at creation time, Base.save() cannot tell
# an insert from an update (it decides based on the primary key being empty).
# The payment_service therefore inserts new transactions through the ORM's
# explicit insert path and reads history via query() on the foreign key -- neither
# of which depends on a single-column primary key.

from app.orm.base import Base
from app.orm.columns import Column
from app.orm.datatypes import Integer, String, Float, Date


class AccountPaymentTransactions(Base):
    payment_id = Column(Integer('INT UNSIGNED'), primary_key=True, nullable=False, default=None)
    transaction_num = Column(Integer('INT'), primary_key=True, nullable=False, default=None)
    confirmation_number = Column(String('VARCHAR', 45), nullable=False, unique=True, default=None)
    payment_datetime = Column(Date('DATETIME'), nullable=False, default=None)
    payment_amount = Column(Float('DECIMAL'), nullable=False, default=None)
    FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID = Column(
        Integer('INT'), primary_key=True, nullable=False,
        foreign_key='UserAccountPayments(payment_id)', default=None)
