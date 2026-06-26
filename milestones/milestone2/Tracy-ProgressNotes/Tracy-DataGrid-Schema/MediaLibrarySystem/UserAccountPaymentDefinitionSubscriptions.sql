create table MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions
(
    useracc_paymentdef_subr_recid int unsigned                          not null
        primary key,
    useracc_subr_recid            int unsigned                          not null,
    useracc_paymentdef_recid      int unsigned                          not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint fk_useracc_paymentdef_recid_PaymentDefinitionSubscriptions
        foreign key (useracc_paymentdef_recid) references MediaLibrarySystem.UserAccountPaymentDefinitions (useracc_paymentdef_recid)
            on update cascade,
    constraint fk_useracc_subr_recid_PaymentDefinitionSubscriptions
        foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions (useracc_subr_recid)
            on update cascade
);

