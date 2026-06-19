create table MediaLibrarySystem.UserAccountPaymentTransactionsTimeStamp
(
    usracc_paytrans_timestamp_recid int auto_increment
        primary key,
    usracc_paytrans_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint uq_usracc_paytrans_recid_PaymentTransactionsTimeStamp
        unique (usracc_paytrans_recid),
    constraint fk_usracc_paytrans_recid_PaymentTransactionsTimeStamp
        foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions (usracc_paytrans_recid)
);

