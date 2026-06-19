create table MediaLibrarySystem.UserAccountSubscriptions
(
    useracc_subr_recid int auto_increment
        primary key,
    useracc_recid      int not null,
    channel_recid      int not null,
    constraint fk_channel_recid_UserAccountSubscriptions
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid),
    constraint fk_useracc_recid_UserAccountSubscriptions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
);

