create table MediaLibrarySystem.UserAccountSubscriptionsTimeStamp
(
    useracc_subr_timestamp_recid int auto_increment
        primary key,
    useracc_subr_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint uq_useracc_subr_recid_UserAccountSubscriptionsTimeStamp
        unique (useracc_subr_recid),
    constraint fk_useracc_subr_recid_UserAccountSubscriptionsTimeStamp
        foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions (useracc_subr_recid)
);

