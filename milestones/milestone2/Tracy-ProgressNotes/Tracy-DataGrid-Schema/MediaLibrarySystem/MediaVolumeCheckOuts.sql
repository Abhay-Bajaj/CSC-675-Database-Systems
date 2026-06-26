create table MediaLibrarySystem.MediaVolumeCheckOuts
(
    mchkout_recid       int unsigned                          not null
        primary key,
    useracc_recid       int unsigned                          not null,
    channel_media_recid int unsigned                          not null,
    record_timestamp    timestamp default current_timestamp() null,
    constraint fk_channel_media_recid_MediaVolumeCheckOuts
        foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid)
            on update cascade,
    constraint fk_useracc_recid_MediaVolumeCheckOuts
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
            on update cascade
);

