create table MediaLibrarySystem.UserAccountPaymentTransactions
(
    usracc_paytrans_recid    int auto_increment
        primary key,
    useracc_paymentdef_recid int     not null,
    paymentdate              date    null,
    paymentamount            decimal null
);

