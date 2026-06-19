create table MediaLibrarySystem.UserAccountsTimeStamp
(
    useracc_timestamp_recid int auto_increment
        primary key,
    useracc_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint useracc_recid
        unique (useracc_recid)
);

