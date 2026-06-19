create table MediaLibrarySystem.UserAccountPaymentTransactionsTimeStamp
(
    usracc_paytrans_timestamp_recid int auto_increment
        primary key,
    usracc_paytrans_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint usracc_paytrans_recid
        unique (usracc_paytrans_recid)
);

