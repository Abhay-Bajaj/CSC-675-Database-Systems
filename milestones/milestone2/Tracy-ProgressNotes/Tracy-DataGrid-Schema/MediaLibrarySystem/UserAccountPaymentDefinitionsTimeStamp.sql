create table MediaLibrarySystem.UserAccountPaymentDefinitionsTimeStamp
(
    useracc_paymentdef_timestamp_recid int auto_increment
        primary key,
    useracc_paymentdef_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint useracc_paymentdef_recid
        unique (useracc_paymentdef_recid)
);

