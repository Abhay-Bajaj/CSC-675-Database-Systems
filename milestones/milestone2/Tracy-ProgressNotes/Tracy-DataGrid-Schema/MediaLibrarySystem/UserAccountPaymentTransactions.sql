create table MediaLibrarySystem.UserAccountPaymentTransactions
(
    usracc_paytrans_recid    int auto_increment
        primary key,
    useracc_paymentdef_recid int     not null,
    paymentdate              date    null,
    paymentamount            decimal null,
    constraint fk_useracc_paymentdef_recid_UserAccountPaymentTransactions
        foreign key (useracc_paymentdef_recid) references MediaLibrarySystem.UserAccountPaymentDefinitions (useracc_paymentdef_recid)
);

