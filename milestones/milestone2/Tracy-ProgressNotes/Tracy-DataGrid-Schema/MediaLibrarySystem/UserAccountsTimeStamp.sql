create table MediaLibrarySystem.UserAccountsTimeStamp
(
    useracc_timestamp_recid int auto_increment
        primary key,
    useracc_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_useracc_recid_UserAccountsTimeStamp
        unique (useracc_recid),
    constraint fk_useracc_recid_UserAccountsTimeStamp
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
);

