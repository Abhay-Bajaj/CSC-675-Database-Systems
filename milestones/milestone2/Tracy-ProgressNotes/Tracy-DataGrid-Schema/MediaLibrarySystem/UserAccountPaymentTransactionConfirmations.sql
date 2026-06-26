create table MediaLibrarySystem.UserAccountPaymentTransactionConfirmations
(
    usracc_paytrans_confirm_recid int unsigned                          not null
        primary key,
    usracc_paytrans_recid         int unsigned                          not null,
    is_confirmed                  tinyint(1)                            not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint uq_usracc_paytrans_recid_TransactionConfirmations
        unique (usracc_paytrans_recid),
    constraint fk_usracc_paytrans_timestamp_recid_TransactionConfirmations
        foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions (usracc_paytrans_recid)
            on update cascade
);

