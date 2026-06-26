create table MediaLibrarySystem.UserAccountPaymentTransactions
(
    usracc_paytrans_recid         int unsigned                          not null
        primary key,
    useracc_paymentdef_subr_recid int unsigned                          not null,
    paymentamount                 decimal                               not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint fk_useracc_paymentdef_subr_recid_AccountPaymentTransactions
        foreign key (useracc_paymentdef_subr_recid) references MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions (useracc_paymentdef_subr_recid)
            on update cascade
);

