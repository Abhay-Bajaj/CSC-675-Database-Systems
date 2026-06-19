create table MediaLibrarySystem.UserAccountPaymentDefinitionsTimeStamp
(
    useracc_paymentdef_timestamp_recid int auto_increment
        primary key,
    useracc_paymentdef_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint uq_useracc_paymentdef_recid_DefinitionsTimeStamp
        unique (useracc_paymentdef_recid),
    constraint fk_useracc_paymentdef_recid_DefinitionsTimeStamp
        foreign key (useracc_paymentdef_recid) references MediaLibrarySystem.UserAccountPaymentDefinitions (useracc_paymentdef_recid)
);

