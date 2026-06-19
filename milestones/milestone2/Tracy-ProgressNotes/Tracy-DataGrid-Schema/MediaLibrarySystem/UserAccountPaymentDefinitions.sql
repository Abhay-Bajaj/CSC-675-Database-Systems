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
    constraint creditcardnumber_UserAccountPaymentDefinitions
        unique (creditcardnumber),
    constraint uq_useracc_recid_UserAccountPaymentDefinitions
        unique (useracc_recid),
    constraint fk_paymentdeftype_code_UserAccountPaymentDefinitions
        foreign key (paymentdeftype_code) references MediaLibrarySystem.PaymentDefinitionTypes (paymentdeftype_code),
    constraint fk_useracc_recid_UserAccountPaymentDefinitions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
);

