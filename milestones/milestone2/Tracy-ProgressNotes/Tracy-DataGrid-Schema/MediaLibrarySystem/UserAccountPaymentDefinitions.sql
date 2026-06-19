create table MediaLibrarySystem.UserAccountPaymentDefinitions
(
    useracc_paymentdef_recid int auto_increment
        primary key,
    useracc_recid            int                                   not null,
    paymentdeftype_code      char(4)                               not null,
    creditcardnumber         char(16)                              not null,
    creditcardexpmonth       char(2)                               null,
    creditcardexpyear        char(2)                               null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint creditcardnumber
        unique (creditcardnumber),
    constraint useracc_recid
        unique (useracc_recid)
);

