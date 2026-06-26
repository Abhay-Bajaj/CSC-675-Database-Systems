create table MediaLibrarySystem.UserAccountPaymentDefinitions
(
    useracc_paymentdef_recid int unsigned                          not null
        primary key,
    useracc_recid            int unsigned                          not null,
    paymentdeftype_code      char(4)                               not null,
    creditcardnumber         char(16)                              not null,
    creditcardexpmonth       char(2)                               not null,
    creditcardexpyear        char(2)                               not null,
    creditcardcode           char(3)                               not null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint creditcardnumber_UserAccountPaymentDefinitions
        unique (creditcardnumber),
    constraint uq_useracc_recid_UserAccountPaymentDefinitions
        unique (useracc_recid),
    constraint fk_paymentdeftype_code_UserAccountPaymentDefinitions
        foreign key (paymentdeftype_code) references MediaLibrarySystem.PaymentDefinitionTypes (paymentdeftype_code)
            on update cascade,
    constraint fk_useracc_recid_UserAccountPaymentDefinitions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
            on update cascade
);

