create table MediaLibrarySystem.UserAccountSubscriptionsTimeStamp
(
    useracc_subr_timestamp_recid int auto_increment
        primary key,
    useracc_subr_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint useracc_subr_recid
        unique (useracc_subr_recid)
);

