create table MediaLibrarySystem.UserAccountPaymentTransactionsDates
(
    usracc_paytrans_date_recid int unsigned                          not null
        primary key,
    usracc_paytrans_recid      int unsigned                          not null,
    paymentdate                date                                  not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint fk_usracc_paytrans_recid_UserAccountPaymentTransactionsDates
        foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions (usracc_paytrans_recid)
            on update cascade
);

