create table MediaLibrarySystem.UserAccountSubscriptions
(
    useracc_subr_recid int unsigned                          not null
        primary key,
    useracc_recid      int unsigned                          not null,
    channel_recid      int unsigned                          not null,
    record_timestamp   timestamp default current_timestamp() null,
    constraint fk_channel_recid_UserAccountSubscriptions
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid)
            on update cascade,
    constraint fk_useracc_recid_UserAccountSubscriptions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
            on update cascade
);

